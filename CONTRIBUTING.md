
# Contribution Guide

Thanks for contributing to VMSeal!  
Before submitting a PR, please read through this document.

## Prerequisites

You need the following tools to contribute:
* a GitHub account;
* a decent Mac with macOS Sonoma or later;
* Xcode (the full IDE)

## Workflow

### Issues

Open issues for anything you're concerned about; including questions.  
Though many projects separate Q&A from issues, here they're allowed.  

**IMPORTANT:** Do not open issues for high-severity security problems.  
Instead, please email them to [git@axelkarlsson.se](mailto:git@axelkarlsson.se) with [this PGP key](https://keys.openpgp.org/vks/v1/by-fingerprint/A3CB58E056F7B68A0746EC122AF6C2AC87667D6D).

### Submitting PRs

All PRs should've been tested, at least interactively, and with unit-tests, if any.  
Always write code in Swift unless you have a **very** good reason not to.  
**Never** include third-party dependencies, as that is a supply-chain attack waiting to happen.  
The `unsafe` keyword should be used sparingly.

#### LLM usage policy

Any source code submitted **must NOT** have been authored by LLMs.  
Using LLM "agents" are not permitted either.

In other words, do not even consider submitting slop; it won't get you anywhere.

## Contact

You may find up-to-date contact methods to VMSeal's lead developer on [his GitHub profile](https://github.com/0xdefoliate).
