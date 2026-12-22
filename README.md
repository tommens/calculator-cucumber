[![](https://img.shields.io/github/v/release/tommens/calculator-cucumber?label=Latest%20Release)](https://github.com/tommens/calculator-cucumber/releases/latest)
[![SWH](https://archive.softwareheritage.org/badge/origin/https://github.com/tommens/calculator-cucumber/)](https://archive.softwareheritage.org/browse/origin/?origin_url=https://github.com/tommens/calculator-cucumber)

Code quality:
![Maven Build](https://github.com/tommens/calculator-cucumber/actions/workflows/maven.yml/badge.svg)
[![Codacy Badge](https://app.codacy.com/project/badge/Grade/6856a0f94d25446ca346cbc15a701d43)](https://www.codacy.com/gh/tommens/calculator-cucumber/dashboard?utm_source=github.com&utm_medium=referral&utm_content=tommens/calculator-cucumber&utm_campaign=Badge_Grade)
[![Quality Gate Status](https://sonarcloud.io/api/project_badges/measure?project=tommens_calculator-cucumber&metric=alert_status)](https://sonarcloud.io/summary/new_code?id=tommens_calculator-cucumber)

Test coverage: ![Coverage](https://raw.githubusercontent.com/tommens/calculator-cucumber/badges/jacoco.svg)
![Branches](https://raw.githubusercontent.com/tommens/calculator-cucumber/badges/branches.svg)

Security analysis:
![CodeQL](https://github.com/tommens/calculator-cucumber/actions/workflows/codeql.yml/badge.svg)
[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/tommens/calculator-cucumber/badge)](https://securityscorecards.dev/viewer/?uri=github.com/tommens/calculator-cucumber)

# Calculating arithmetic expressions

## About

This repository contains Java code for computing arithmetic expressions. It is
deliberately incomplete as it serves to be the basis of all kinds of extensions,
such as a more sophisticated Calculator application. The code was written to be
used for educational purposes at the University of Mons, Belgium in the context
of the software evolution course.

### Unit testing and BDD

- All tests can be found in the src/test directory. They serve as executable
  documentation of the source code.
- The source code is accompanied by a set of JUnit 6 unit tests. These tests can
  be written and run in the usual way. If you are not familiar with unit testing
  or JUnit 6, please refer to https://junit.org/.
- The source code is accompanied by a set of Cucumber BDD scenarios, also
  running in JUnit. If you are not familiar with Cucumber and BDD, please refer
  to https://cucumber.io/docs/cucumber/. The BDD scenarios are specified as
  .feature files in the src/test/resources directory. Some classes defined in
  src/test take care of converting these scenarios to executable JUnit tests.

### Prerequisites

- You will need to have a running version of Java 25 (or later) on your machine
  in order to be able to compile and execute this code.
- You will need to have a running version of Maven, since this project is
  accompanied by a pom.xml file so that it can be installed, compiled, tested
  and run using Maven.

### Development Environments

There are several ways to set up your development environment. You can use
Nix, or set up your environment manually.

#### Using Nix

This approach will setup a development environment using the
[Nix](https://nixos.org) package manager. No containerisation is used: Nix
provides the exact versions of Java and Maven required by this project (as
specified in the flake.nix file), without installing them system-wide and
without affecting your other projects.

1. Install Nix package manager: `curl -L https://nixos.org/nix/install | sh`
2. Enable the (still experimental) Nix flakes feature, which is not enabled by
   default by the installer, by adding the following line to
   `~/.config/nix/nix.conf` (create the file if it does not exist yet):
   `experimental-features = nix-command flakes`
3. Go to the project root folder
4. Run `nix develop` to enter the development environment
5. Once you are done, you can exit the environment by running `exit`

### Installation and testing instructions

- Upon first use of the code in this repository, you will need to run "mvn clean
  install" to ensure that all required project dependencies and Maven plugins
  (e.g. JUnit, Cucumber and JaCoCo) will be downloaded and installed locally.
  Note that Maven does not install Java itself: a suitable version of Java must
  already be installed (see the prerequisites above).
- Assuming you have a sufficiently recent version of Maven installed (the
  required versions are specified as properties in the POM file), you can
  compile the source code using "mvn compile"
- Once the code is compiled, you can execute the main class of the Java code
  using "mvn exec:java"
- The tests and BDD scenarios are executable with Maven using "mvn test"
- Note that the tests are also executed when you do a "mvn install". It is
  possible to skip those tests by providing an extra parameter. For details of
  more advanced uses of Maven, please refer to its official documentation
  https://maven.apache.org/guides/.

### Test reports, test coverage and JavaDoc

- In addition to testing the code, "mvn test" will also generate a test coverage
  report (in HTML format) using JaCoCo. This test coverage is generated in
  target/site/jacoco.
- When packaging the code using "mvn package" the JavaDoc code documentation
  will be generated and stored in target/reports/apidocs.
- The results of the Cucumber BDD scenarios are published online as a
  [Cucumber Report](https://reports.cucumber.io/) each time the tests are run
  (locally as well as in the GitHub Actions workflows). This is enabled by the
  setting `cucumber.publish.enabled=true` in
  src/test/resources/junit-platform.properties. A link to the report is printed
  in the test output. Be aware that this report is publicly accessible to
  anyone who has the link, and is automatically deleted after 24 hours. To run
  the tests without publishing the report, use
  "mvn test -Dcucumber.publish.enabled=false".

## Built With

- [Maven](https://maven.apache.org/) - an open source build automation and
  dependency management tool
- [JUnit 6](https://junit.org/) - a unit testing framework for Java
- [Cucumber](https://cucumber.io/docs/cucumber/) - a tool for Behaviour-Driven
  Development
- [JaCoCo](https://www.jacoco.org) - a code coverage library for Java
- [JavaDoc](https://docs.oracle.com/en/java/javase/25/javadoc/javadoc.html) - a
  code documentation tool for Java

## Versioning

We use [SemVer](http://semver.org/) for versioning. For the versions available,
see the
[tags on this repository](https://github.com/tommens/calculator-cucumber/tags).

## Contributors

- Tom Mens
- Gauvain Devillez @GauvainD
- Damien Legay @DamienLegay

## Licence

[This code is available under the GNU General Public License v3.0](https://choosealicense.com/licenses/gpl-3.0/)
(GPLv3)

## Acknowledgments

- Software Engineering Lab, Faculty of Sciences, University of Mons, Belgium.
