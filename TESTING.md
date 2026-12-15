# Milestone 3 — real participant evidence (blank until tested)
Number of participants: 2
Testing method: Practical user testing and functional verification

1. Testing Objective

The objective was to verify the working core of LIWA 365, including visitor interest registration, shared database storage, demand matching, transport interest aggregation and financial feasibility calculations.

The testing also evaluated the usability and perceived usefulness of the platform.

2. Participant Testing

Participant 1 — Visitor Perspective

Device: Laptop

Task: Use the platform to explore visitor preferences and budget-based trip planning.

Outcome: Successful.

Feedback: The participant found it easy to plan and calculate a trip according to their needs and budget.

Participant 2 — Community Opportunity Perspective

Device: Mobile phone

Task: Explore the Community Opportunity Engine and assess its usefulness for youth-led experiences.

Outcome: Successful.

Feedback: The participant considered the platform useful for identifying opportunities that could benefit local youth.

3. Functional Testing Results

Functionality

Result

Visitor interest registration

Pass

Supabase database integration

Pass

Shared data storage

Pass

Compatible visitor interest matching

Pass

Transport interest aggregation

Pass

Discounted ticket calculation

Pass

Break-even attendance calculation

Pass

Projected revenue calculation

Pass

Projected surplus and deficit calculation

Pass

4. Community Opportunity Engine Verification

The engine was evaluated using a desert photography experience scenario.

Parameter

Value

Experience

Desert photography

Preferred date

19 January 2027

Departure area

Abu Dhabi

Maximum visitor budget

AED 120

Original ticket price

AED 150

Return discount

20%

Estimated operating costs

AED 3,000

Hypothetical paying attendees

30

Observed Results

Output

Result

Shared visitor interest entries

4

Compatible interests

1

Shared transport interest

Abu Dhabi: 1

Discounted ticket price

AED 120

Break-even attendance

25

Hypothetical ticket revenue

AED 3,600

Hypothetical surplus

AED 600

Interest-based projected deficit

AED 2,880

The results demonstrate the engine's ability to distinguish compatible visitor interests from total registrations and assess financial feasibility before an experience is launched.

5. Limitations and Future Improvements

Registered interests do not represent confirmed bookings or paying customers.

Financial projections are based on illustrative operating costs.

Testing was limited to two participants.

Further validation with Al Dhafra youth, residents and local businesses is required.

Production-level authentication, booking and transport partnerships remain future development priorities.

6. Conclusion

LIWA 365 successfully demonstrated its working core through functional verification and testing with two real participants using different device types.

The feedback indicates that the platform has potential to support budget-conscious visitor planning and identify economic opportunities for local youth.

The prototype demonstrates a demand-first approach to community entrepreneurship, helping organisers evaluate potential experiences before committing financial resources.

Overall working-core testing result: Pass (internal assessment).

7. Project Links

Live prototype:
https://noshhslayy.github.io/liwa365/

GitHub repository:
https://github.com/noshhslayy/liwa365

8. Supporting Evidence

## 8. Supporting Evidence

All supporting screenshots are available in the evidence folder
of this GitHub repository.

### Figure 1 — Visitor Interest Registration

![Visitor Interest](evidence/visitor%20interest.png)

Evidence of successful visitor interest registration.

### Figure 2 — Community Opportunity Engine

![Community Opportunity Engine](evidence/Community%20oppurtunity1.png)

Evidence of the Community Opportunity Engine functionality.

### Figure 3 — Community Opportunity Engine Results

![Community Opportunity Results](evidence/Community%20oppurtunity2.png)

Evidence of demand matching and financial feasibility calculations.

### Figure 4 — Supabase Database Verification

![Supabase Database](evidence/Supabase-database.png)

Evidence of successful shared online data storage.

Participant identities have been omitted to preserve privacy.