# taRgrey change log

## 0.3.0
update to Alpine 3.25 / perl 5.44.0 / Berkeley DB 5.3.28
build the Perl BerkeleyDB 0.67 binding from CPAN against the current
Alpine packages instead of using the Alpine 3.15 repositories, and
fetch, patch and install postgrey 1.37 from its upstream release tag
in the builder stage (no longer shipped by Alpine); postgrey is now
installed to /usr/local/bin/postgrey

## 0.2.14
update to Alpine 3.25 / openssl 3.5.10
note that Perl & Berkeley DB are from 3.15 repositories

## 0.2.13
update to Alpine 3.24 / openssl 3.5.7
note that Perl & Berkeley DB are from 3.15 repositories

## 0.2.12
update to Alpine 3.23 / openssl 3.5.4
note that Perl & Berkeley DB are from 3.15 repositories

## 0.2.11
update to Alpine 3.22 / openssl 3.5.0
note that Perl & Berkeley DB are from 3.15 repositories

## 0.2.10
update to Alpine 3.21 / openssl 3.3.2
note that Perl & Berkeley DB are from 3.15 repositories

## 0.2.9
update to Alpine 3.20 / openssl 3.3.0
note that Perl & Berkeley DB are from 3.15 repositories

## 0.2.8
update to Alpine 3.19 / openssl 3.1.4 / perl 5.34.2
note that Perl & Berkeley DB are from 3.15 repositories

## 0.2.7
update to Alpine 3.18 / openssl 3.1.0 / perl 5.34.0
note that Perl & Berkeley DB are from 3.15 repositories

## 0.2.6
update to Alpine 3.16 / openssl 1.1.1o
note that the Berkeley DB is from 3.15 repositories, as it got removed in 3.16

## 0.2.5
update to Alpine 3.15 / openssl 1.1.1l

## 0.2.4
update to Alpine 3.14 / openssl 1.1.1k

## 0.2.3
update to Alpine 3.13

## 0.2.2
update to openssl 1.1.1g

## 0.2.1
update to Alpine 3.11

## 0.2.0
add timezone support for logging, improve documentation

## 0.1.0
initial packaging of the software on Alpine 3.10
