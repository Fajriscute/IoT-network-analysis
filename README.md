# IoT-network-analysis
IoT Network Traffic Analysis
Project Objective
The primary goal of this project was to perform an in-depth security analysis of IoT network traffic. By processing raw network logs, I aimed to identify attack patterns and understand the behavioral characteristics of the traffic, which is critical for proactive threat hunting.  
Tools & Tech Stack
 Database Management: Utilized SQLite (DB Browser for SQLite) for handling large-scale, unstructured datasets.  
 Query Language: SQL was leveraged for rigorous data cleaning, filtering, and statistical aggregation.  
Analysis Methodology
The analysis followed a systematic technical workflow to ensure data integrity and actionable insights:
 Data Ingestion & Cleaning: Importing logs into an SQLite database, followed by cleaning processes such as addressing structural inconsistencies to ensure accurate querying.  
 Statistical Aggregation: Executing SQL queries to calculate event frequency, protocol distribution, and connection state analysis.  
 Logical Filtering: Implementing SQL ⁠HAVING⁠ clauses with threshold logic (e.g., ⁠Attack_Count > 100⁠) to isolate malicious activity from normal network traffic.  
Key Findings
 Anomaly Detection: Approximately 80.25% of the traffic is associated with the ⁠RST⁠ (Reset) state, a significant anomaly potentially linked to ⁠Reconnaissance⁠ (port scanning) or ⁠DoS⁠ (Denial of Service) attempts.  
 Actionable Intelligence: Successfully mapped protocol interactions, enabling the identification of high-frequency source IPs that exhibit scanning-like behavior.  
Security Recommendations (Defense in Depth)
 Strict Filtering: Apply granular firewall rules to throttle or drop disproportionate traffic associated with the ⁠RST⁠ state.  
 Threshold-Based Alerting: Implement automated alerts for source IPs that exceed normal connection frequency to mitigate potential scanning behavior.  
 Operational Integration: Integrate these analytical findings into an Intrusion Detection System (IDS) for automated threat mitigation.  
Impact Assessment & Future Work
 Business Impact: The detected anomalies lead to resource exhaustion, threatening the availability and stability of IoT devices in sensitive environments.  
 Future Scope: I propose developing an automated analysis pipeline using Python to perform time-series analysis, allowing for the comparison of current traffic against a "normal" network baseline.  
Conclusion
This project demonstrates that data-driven security is the foundation of an effective defense. By moving from basic log review to actionable threat intelligence, I have highlighted the vital importance of data literacy in modern cybersecurity. 
