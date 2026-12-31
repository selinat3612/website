+++
title = "Optum"
description = "Building a data validation tool to expedite catching billing errors for insurance customers"
weight = 2
[extra]
thumbnail = "logo.jpg"
summary = "I investigated why inconsistencies between customer-facing insurance claims data and backend APIs were creating confusion for both users and internal teams. This case study showcases how I translated complex healthcare data systems into an intuitive, validation-focused dashboard that improved accuracy and streamlined error detection."
tags = ["Product Design", "React.js", "Postman", "APIs"]
facts = [
    {label = "Role", value = "UX Designer, Frontend Developer"},
    {label = "Team", value = "Claims"},
    {label = "Timeline", value = "June - August 2023"},
]
+++

## Overview

On Optum’s Claims team, I led frontend development on a team of four to build a contract auditing tool designed to reduce manual auditing effort and prevent costly billing errors. Working closely with engineers, I translated complex claims data into an intuitive dashboard that surfaces discrepancies in seconds. By prioritizing clarity, visual hierarchy, and accessibility, I helped create a tool that enables faster, more confident decision-making in a high-stakes healthcare environment.

{{ <figure src={['hero.jpg']} alt={['Illustration of a person looking at charts and documents through a large magnifying glass']} /> }}

## The Challenge

**How might we help engineers quickly identify and resolve data inconsistencies before they impact customers?**

Insurance claims are critical to ensuring providers are paid correctly and patients fully understand their benefits, but they’re often inaccurate.

At Optum, claims data from backend APIs was being pushed directly to customer-facing portals without validation. This led to mismatches between what users saw and what their plans actually covered, creating confusion, billing errors, and increased support burden.

Internally, engineers had to manually audit large volumes of data to catch these discrepancies. This caused a slow and error-prone process which equally affected millions of customers.

{{ <figure src={['challenge.jpg']} alt={['Illustration of a magnifying glass finding an error in a document']} /> }}

## Design Process

To understand the problem space, I worked directly with engineers, who are the primary users of the tool, through daily conversations and feedback sessions. From this, I quickly learned that:

{% <points> %}
- Even technical users struggle to scan dense datasets efficiently.
- Manual auditing was repetitive and time-consuming.
- Speed and clarity were more valuable than feature complexity.
{% </points> %}

Using these insights, I focused on designing for rapid visual scanning and prioritization:

- Explored existing data validation tools to identify best practices
- Iterated on layouts that emphasized hierarchy and readability
- Designed visual cues (such as icons and color pairing) to reduce cognitive load
- Continuously validated decisions with engineers to ensure usability in daily workflows

## Solution

We built a data validation dashboard that compares customer-facing claims data with backend API data and flags discrepancies in real time. The interface was designed to be clear and scannable, allowing engineers to quickly understand what’s wrong and where to act without digging through unnecessary data.

Some key features included:

{% <points> %}
- **Prioritized View**\
  Any mismatches were flagged to the top of the page, allowing engineers to gather info from a quick scan.
- **Color/Icon System**\
  A familiar color/icon system for data validation was used for quick recognition. Red/X and green/✓.
- **Filtering**\
  A filtering feature allowed engineers to isolate specific issues efficiently.
{% </points> %}

## Impact

By the end of the three months, we delivered a functional MVP that streamlined the auditing process and reduced reliance on manual checks. The new tool automated **90% of manual validation steps** and allowed engineers to identify errors in **under 2 minutes**. This means errors are caught before reaching customers, claims data is more accurate which leads to improved trust with customers, and operational efforts are reduced. Ultimately, this tool helps ensure that patients receive accurate information about their healthcare coverage while enabling Optum to operate more efficiently and reliably.

## Reflection

### Technical users are still human

I initially assumed engineers would prefer raw data and flexibility in knowing each number, but learned that clarity and prioritization matter just as much. Especially with complex datasets that contain valuable and vulnerable data, knowing less is often better.

### Data visualization is a UX problem

What's the use of data if no one can read it? I learned that even important, accurate data can be ineffective if not presented clearly. Designing for scanability and visual hierarchy is just as important as gathering the data and ensuring it's correct.
