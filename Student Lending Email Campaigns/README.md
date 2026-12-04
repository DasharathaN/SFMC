# Student Lending Communications | SFMC Dynamic Content Lab

Independent educational portfolio project inspired by the public student-finance domain of Citizens Bank (https://www.citizensbank.com/homepage.aspx). Not affiliated with or approved by the bank. No client assets, real offers, customer records or actual campaign deployment. The bank's current products and terms have not been verified.

## Objective
One master email renders educational content for adult students and parents, based on audience role, broad region and explicit content preference. Age is used only as an adult-audience gate. Gender is not used for financial targeting or terms. No application links, rates, eligibility decisions or promotional loan offers.

## Components
- master-email.html: AMPscript conditional blocks and responsive HTML.
- automation.sql: proposed audience preparation.
- sample-data.csv: synthetic audience records.
- demo.html: standalone interactive preview.
- docs/journey.md: proposed Journey Builder and Automation Studio configuration.
- logic.js / logic.test.js: local decision model and test suite.

## Status
Source code and documentation only; SFMC execution, browser testing and compliance review pending. Run node --test logic.test.js with Node 18+. No test results claimed.
