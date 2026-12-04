# frozen_string_literal: true

require 'openssl'
require 'rbconfig'
require 'yaml'
require_relative '../../../puppet/indirector/node/plain'

class Puppet::Node::Foreman < Puppet::Node::Plain
  desc "Always return an empty node object. Assumes you keep track of nodes
    in flat file manifests.  You should use it when you don't have some other,
    functional source you want to use, as the compiler will not work without a
    valid node terminus.

    Note that class is responsible for merging the node's facts into the
    node instance and optionally uploading those facts to Foreman before it is
    returned."

  def find(request)
    node = super
    node.environment = request.environment
    facts = request.options[:facts].is_a?(Puppet::Node::Facts) ? request.options[:facts] : nil

    node.fact_merge(facts)

    if SETTINGS[:facts]
      begin
        certname = request.key
        req = generate_fact_request(certname, node)
        upload_facts(certname, req)
      rescue => e
        Puppet.err e
      end
    end

    node
  end

  private

  if RbConfig::CONFIG['host_os'] =~ /freebsd|dragonfly/i
    @@settings_file ||= '/usr/local/etc/puppet/foreman.yaml'
    @@custom_trusted_oid_mapping_file ||= '/usr/local/etc/puppet/custom_trusted_oid_mapping.yaml'
  else
    @@settings_file ||= File.exist?('/etc/puppetlabs/puppet/foreman.yaml') ? '/etc/puppetlabs/puppet/foreman.yaml' : '/etc/puppet/foreman.yaml'
    @@custom_trusted_oid_mapping_file ||= File.exist?('/etc/puppetlabs/puppet/custom_trusted_oid_mapping.yaml') ? '/etc/puppetlabs/puppet/custom_trusted_oid_mapping.yaml' : '/etc/puppet/custom_trusted_oid_mapping.yaml'
  end

  SETTINGS = YAML.load_file(@@settings_file) unless File.exist?(@@settings_file) || {}

  PUPPET_OIDS = {
    # ppRegCertExt OIDs
    '1.3.6.1.4.1.34380.1.1.1' => 'pp_uuid',
    '1.3.6.1.4.1.34380.1.1.2' => 'pp_instance_id',
    '1.3.6.1.4.1.34380.1.1.3' => 'pp_image_name',
    '1.3.6.1.4.1.34380.1.1.4' => 'pp_preshared_key',
    '1.3.6.1.4.1.34380.1.1.5' => 'pp_cost_center',
    '1.3.6.1.4.1.34380.1.1.6' => 'pp_product',
    '1.3.6.1.4.1.34380.1.1.7' => 'pp_project',
    '1.3.6.1.4.1.34380.1.1.8' => 'pp_application',
    '1.3.6.1.4.1.34380.1.1.9' => 'pp_service',
    '1.3.6.1.4.1.34380.1.1.10' => 'pp_employee',
    '1.3.6.1.4.1.34380.1.1.11' => 'pp_created_by',
    '1.3.6.1.4.1.34380.1.1.12' => 'pp_environment',
    '1.3.6.1.4.1.34380.1.1.13' => 'pp_role',
    '1.3.6.1.4.1.34380.1.1.14' => 'pp_software_version',
    '1.3.6.1.4.1.34380.1.1.15' => 'pp_department',
    '1.3.6.1.4.1.34380.1.1.16' => 'pp_cluster',
    '1.3.6.1.4.1.34380.1.1.17' => 'pp_provisioner',
    '1.3.6.1.4.1.34380.1.1.18' => 'pp_region',
    '1.3.6.1.4.1.34380.1.1.19' => 'pp_datacenter',
    '1.3.6.1.4.1.34380.1.1.20' => 'pp_zone',
    '1.3.6.1.4.1.34380.1.1.21' => 'pp_network',
    '1.3.6.1.4.1.34380.1.1.22' => 'pp_securitypolicy',
    '1.3.6.1.4.1.34380.1.1.23' => 'pp_cloudplatform',
    '1.3.6.1.4.1.34380.1.1.24' => 'pp_apptier',
    '1.3.6.1.4.1.34380.1.1.25' => 'pp_hostname',
    '1.3.6.1.4.1.34380.1.1.26' => 'pp_owner',
    # ppAuthCertExt OIDs
    '1.3.6.1.4.1.34380.1.3.1' => 'pp_authorization',
    '1.3.6.1.4.1.34380.1.3.2' => 'pp_auth_auto_renew',
    '1.3.6.1.4.1.34380.1.3.13' => 'pp_auth_role',
    '1.3.6.1.4.1.34380.1.3.39' => 'pp_cli_auth',
  }.freeze

  def url
    SETTINGS[:url] || raise(Puppet::Error, "Must provide URL in #{@@settings_file}")
  end

  def custom_trusted_oid_mapping
    return {} unless File.readable?(@@custom_trusted_oid_mapping_file)

    custom_trusted_oids = {}
    mapping = YAML.load_file(@@custom_trusted_oid_mapping_file)
    mapping['oid_mapping'].keys.each do |oid|
      shortname = mapping['oid_mapping'][oid].fetch("shortname", oid)
      custom_trusted_oids.store(oid, shortname)
    end
    custom_trusted_oids
  end

  def initialize_http(uri)
    http = Net::HTTP.new(uri.host, uri.port)
    http.open_timeout = SETTINGS[:timeout]
    http.read_timeout = SETTINGS[:timeout]
    http.use_ssl = uri.scheme == 'https'
    if http.use_ssl?
      if SETTINGS[:ssl_ca] && !SETTINGS[:ssl_ca].empty?
        http.ca_file = SETTINGS[:ssl_ca]
        http.verify_mode = OpenSSL::SSL::VERIFY_PEER
      else
        http.verify_mode = OpenSSL::SSL::VERIFY_NONE
      end
      if SETTINGS[:ssl_cert] && !SETTINGS[:ssl_cert].empty? && SETTINGS[:ssl_key] && !SETTINGS[:ssl_key].empty?
        http.cert = OpenSSL::X509::Certificate.new(File.read(SETTINGS[:ssl_cert]))
        http.key  = OpenSSL::PKey::RSA.new(File.read(SETTINGS[:ssl_key]), nil)
      end
    end
    http
  end

  def fetch_certificate(certname)
    ca_server = Puppet[:ca_server]
    ca_port = Puppet[:ca_port]

    uri = URI("https://#{ca_server}:#{ca_port}/puppet-ca/v1/certificate/#{certname}")

    http = initialize_http(uri)

    req = Net::HTTP::Get.new(uri.request_uri)
    req['Accept'] = 'text/plain'

    response = http.request(req)
    unless response.is_a?(Net::HTTPSuccess)
      raise "Failed to fetch certificate for '#{certname}' from #{uri} (HTTP #{response.code} #{response.message})"
    end

    OpenSSL::X509::Certificate.new(response.body)
  end

  def asn1_encoded?(data)
    return false unless data.is_a?(String) && !data.empty?

    asn1 = OpenSSL::ASN1.decode(data)
    asn1.to_der.bytesize == data.bytesize
  rescue OpenSSL::ASN1::ASN1Error
    false
  end

  def asn1_to_ruby(data)
    case data
    when asn1_encoded?(data)
      asn1_to_ruby(OpenSSL::ASN1.decode(data))
    when OpenSSL::ASN1::Sequence, OpenSSL::ASN1::Set
      data.value.map { |child| asn1_to_ruby(child) }
    else
      data.value
    end
  end

  def extract_trusted_facts(cert)
    trusted_facts = {}
    cert.extensions.each do |ext|
      oid = ext.oid
      oids = PUPPET_OIDS.merge(custom_trusted_oid_mapping)
      key = oids.fetch(oid, oid)

      case key
      when 'subjectKeyIdentifier'
        trusted_facts[key] = cert.subject_key_identifier.unpack1('H*').scan(/../).join(':').upcase
      when 'authorityKeyIdentifier'
        trusted_facts[key] = cert.authority_key_identifier.unpack1('H*').scan(/../).join(':').upcase
      when 'keyUsage'
        trusted_facts[key] = ext.value
      when 'basicConstraints'
        trusted_facts[key] = ext.value
      else
        asn1 = OpenSSL::ASN1.decode(ext.to_der)
        data = asn1.value.last.value
        value = asn1_to_ruby(OpenSSL::ASN1.decode(data))
        trusted_facts[key] = value.is_a?(Array) ? value.join(', ') : value
      end
    end
    trusted_facts
  end

  def build_body(certname, node)
    facts = node.facts.values.to_h
    hostname = facts['fqdn'] || certname

    # if there is no environment in facts get it from node
    unless facts.key?('environment') || facts.key?('agent_specified_environment')
      facts['environment'] = node.environment_name.to_s
    end

    begin
      require 'facter'
      facts['puppetmaster_fqdn'] = Facter.value('networking.fqdn').to_s
    rescue LoadError
      facts['puppetmaster_fqdn'] = `hostname -f`.strip
    end

    if SETTINGS[:include_trusted_facts]
      cert = fetch_certificate(certname)
      trusted = extract_trusted_facts(cert)
      facts['trusted'] = trusted if trusted
    end

    # filter any non-printable char from the value, if it is a String
    facts.each do |key, val|
      if val.is_a? String
        facts[key] = val.scan(/[[:print:]]/).join
      end
    end

    { 'facts' => facts, 'name' => hostname, 'certname' => certname }
  end

  def generate_fact_request(certname, node)
    uri = URI.parse("#{url}/api/hosts/facts")
    req = Net::HTTP::Post.new(uri.request_uri)
    req.add_field('Accept', 'application/json,version=2')
    req.content_type = 'application/json'
    req.body = build_body(certname, node).to_json
    req
  rescue => e
    raise "Could not generate facts for Foreman: #{e}"
  end

  def upload_facts(certname, req)
    return nil if req.nil?

    uri = URI.parse("#{url}/api/hosts/facts")
    begin
      initialize_http(uri).start do |http|
        response = http.request(req)
        unless response.code.start_with?('2')
          raise "#{certname}: During the fact upload the server responded with: #{response.code} #{response.message}.\n#{response.body}"
        end
      end
    rescue => e
      raise "Could not upload facts to Foreman: #{e}"
    end
  end
end
