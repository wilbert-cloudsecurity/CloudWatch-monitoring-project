# CloudWatch Security Observability Lab

## 📌 Project Goals
The objective of this lab is to demonstrate a **centralized logging architecture** on AWS. It involves streaming real-time security events from an EC2 instance to CloudWatch Logs for auditing and incident response.

## 🏗️ Architecture Flow

1. **EC2 Instance:** Generates logs via a custom telemetry script.
2. **CloudWatch Agent:** Monitors and streams local files to the AWS Cloud.
3. **Logs Insights:** Provides a SQL-based interface to filter and analyze security threats.

## 📊 Evidence & Results
I utilized **CloudWatch Logs Insights** to perform a forensic audit on the simulated traffic.

## 🛠️ Challenges & Troubleshooting

During the development of this lab, I encountered a common real-world challenge regarding **CloudWatch Metric Filters propagation**:

* **The Issue:** After configuring the Metric Filter to detect `ERROR` patterns, the custom namespace did not appear immediately in the "All Metrics" console, despite the "Test Pattern" tool showing successful matches.
* **The Root Cause Analysis:** I identified that CloudWatch requires a consistent flow of data and a specific propagation time (usually 2-5 minutes) before initializing a new Custom Namespace. Additionally, case-sensitivity in the filter pattern (`ERROR` vs `error`) played a crucial role.
* **The Solution:** Instead of waiting for the visual graph, I pivoted to **CloudWatch Logs Insights**. This allowed me to perform a direct forensic audit of the log streams using SQL-like queries, which proved to be a more efficient way to analyze security incidents in real-time.
* **Key Lesson:** In a production environment, logs are often more reliable for immediate troubleshooting than aggregated metrics, which are better suited for long-term trend analysis.

**Audit Query:**

\`\`\`sql
fields @timestamp, @message
| filter @message like /ERROR/ or @message like /INFO/
| sort @timestamp desc
\`\`\`

**Output Verification:**
![Security Audit Results](./screenshots/image_7daf0d.png)

## 🛠️ Tech Stack
- **Cloud Provider:** AWS (EC2, IAM, CloudWatch).
- **Environment:** Amazon Linux 2023.
- **Languages:** Bash Scripting, CloudWatch Query Language (SQL-like).
