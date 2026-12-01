Development Utilities
=====================

The scripts in this directory are utility scripts useful during development.

binary_search_specs.rb
----------------------

This script, written by Nick Lewis, is useful if you encounter a spec failure which only occurs when run in some sequence with other specs.  If you have a spec which passes by itself, but fails when run with the full spec suite, this script will help track it down.

The puppet spec/spec_helper.rb checks for an environment variable LOG_SPEC_ORDER.  If this is present, it will save the current order of the spec files to './spec_order.txt'.

This file is then used by binary_search_specs.rb so that:

    $ ./util/binary_search_specs.rb spec/unit/foo_spec.rb

will begin bisecting runs before and after this spec until it narrows down to a candidate which seems to be effecting foo_spec.rb and causing it to fail.

### with parallel-spec

To get the groups that the parallel task is running, run: be util/rspec_grouper 1000. Then run each spit out file with "be util/rspec_runner <groupfile>". If it fails, rename it to spec_order.txt and run the binary script.
