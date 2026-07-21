# Gifthealth Pharmacy Prescription Processing System

## Overview
This application processes pharmacy prescription events and generates patient income reports.

## Usage
ruby bin/process_prescriptions input.txt

## How Income Works
- Fill event: +$5 income
- Return event: -$1 income
- Patients without "created" event are ignored

## Example

Input:
Nick A created
Mark B created
Mark B filled
Mark C filled
Mark B returned
John E created
Mark B filled
Mark B filled
Paul D filled
John E filled
John E returned

Output:
John: 0 fills -$1 income
Mark: 2 fills $9 income
Nick: 0 fills $0 income

## Setup
bundle install
bundle exec rspec
ruby bin/process_prescriptions test_files/sample_input.txt

## Assumptions
- No spaces in patient/drug names
- Events processed in order
- Return events have prior filled events
- Patients without created event produce no output