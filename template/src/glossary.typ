
#let glossary-entries = (
  (
    key: "ISR",
    long: "Interrupt Service Routine",
  ),
  (
    key: "ARO",
    long: "Annualized Rate of Occurrence",
  ),
  // (
  //   key: "CA1",
  //   short: "CA",
  //   long: "Certificate Authority",
  // ),
  // (
  //   key: "CA2",
  //   short: "CA",
  //   long: "Collision Avoidance",
  // ),
  // (
  //   key: "CRL",
  //   long: "Certificate Revocation List",
  //   description: [
  //     A list of digital certificates that have been revoked by the issuing @CA1
  //     and should no longer be trusted.
  //   ],
  // ),
  // (
  //   key: "CSR",
  //   long: "Certificate Signing Request",
  // ),
  // (
  //   key: "DLP1",
  //   short: "DLP",
  //   long: "Data Loss Prevention",
  // ),
  // (
  //   key: "DLP2",
  //   short: "DLP",
  //   long: "Discrete Logarithm Problem",
  // ),
  // (
  //   key: "DNS",
  //   long: "Domain Name System",
  // ),
  // (
  //   key: "DNS_spoofing",
  //   short: "DNS Spoofing",
  //   description: [
  //     Attacker intercepts a #glss("DNS") request and returns their address
  //     instead. A man-in-the-middle attack can then follow. Protection methods
  //     include: #glss("DoH"), #glss("DoT"), #glss("DNSSEC"), #glss("IDS"),
  //     #glss("IPS"), and #glss("WAF").
  //   ],
  // ),
  // (
  //   key: "DNSSEC",
  //   long: "Domain Name System Security Extensions",
  // ),
  // (
  //   key: "DoH",
  //   long: "DNS over HTTPS",
  // ),
  // (
  //   key: "DoT",
  //   long: "DNS over TLS",
  // ),
  // (
  //   key: "IDS",
  //   long: "Intrusion Detection System",
  // ),
  // (
  //   key: "HIDS",
  //   long: "Host-based IDS",
  // ),
  // (
  //   key: "NIDS",
  //   long: "Network IDS",
  // ),
  // (
  //   key: "IPS",
  //   long: "Intrusion Prevention System",
  // ),
  // (
  //   key: "MDM",
  //   long: "Mobile Device Management",
  // ),
  // (
  //   key: "NGFW",
  //   long: "Next Generation Fire Wall",
  // ),
  // (
  //   key: "OCSP",
  //   long: "Online Certificate Status Protocol",
  //   description: [
  //     Protocol to check the revocation status of digital certificates in real
  //     time.
  //     - Alternative to @CRL:pl.
  //     - Less used and is being phased out by some @CA1:pl.
  //   ],
  // ),
  // (
  //   key: "MTBF",
  //   long: "Mean Time Between Failures",
  // ),
  // (
  //   key: "PCIDSS",
  //   long: "Payment Card Industry Data Security Standard",
  // ),
  // (
  //   key: "RTO",
  //   long: "Recovery Time Objective",
  //   description: [
  //     Maximum acceptable downtime after a disaster.
  //   ],
  // ),
  // (
  //   key: "RPO",
  //   long: "Recovery Point Objective",
  //   description: [
  //     The point in time to which the systems and/or data must be recovered to
  //     from before the disaster occurred.
  //   ],
  // ),
  // (
  //   key: "RDoS Attack",
  //   long: "Reflected Denial of Service Attack",
  //   description: [
  //     The attacker sends packets to the reflector servers with the
  //     return/source address set to the victim's IP address. The victim then
  //     gets overwhelmed by all the response packets.
  //   ],
  // ),
  // (
  //   key: "rykfe",
  //   short: "'.ryk' File Extension",
  //   description: [
  //     Associated with the _Ryuk_ ransomware which uses this file extension for
  //     files that it encrypts.
  //   ],
  // ),
  // (
  //   key: "SLE",
  //   long: "Single Loss Expectancy",
  // ),
  // (
  //   key: "SIEM",
  //   long: "Security Information and Event Management",
  //   description: [
  //     A software solution used in cybersecurity to aggregate and analyze
  //     security-related data from various sources within an organization's IT
  //     infrastructure. This data helps in detecting abnormal behaviour and
  //     potential cyber attacks, providing a central place to collect events
  //     and alerts.
  //   ],
  // ),
  // (
  //   key: "SOAR",
  //   long: "Security Orchestration, Automation, and Response",
  //   description: [
  //     A set of tools designed to help organizations respond to incidents more
  //     efficiently and effectively.
  //   ],
  // ),
  // (
  //   key: "UTM",
  //   long: "Unified Threat Management",
  //   description: [
  //     Key features: Firewall Protection, @IDS & @IPS, Anti-Virus & Anti-Malware,
  //     E-Mail Filtering, #glss("VPN").
  //   ],
  // ),
  // (
  //   key: "VPN",
  //   long: "Virtual Private Network",
  // ),
  // (
  //   key: "VDI",
  //   long: "Virtual Desktop Infrastructure",
  // ),
  // (
  //   key: "VPC",
  //   long: "Virtual Private Cloud",
  // ),
  // (
  //   key: "WAF",
  //   long: "Web Application Firewall",
  // ),
  // (
  //   key: "Whaling",
  //   description: [
  //     A highly targeted phishing attack aimed at senior executives or
  //     high-profile individuals within an organization.
  //   ],
  // ),
  // (
  //   key: "XSS",
  //   long: "Cross Site Script",
  // ),
  // (
  //   key: "X-XSS-Protection",
  //   description: [
  //     The HTTP header used to block @XSS:pl. However, it is
  //     recommended to use the _Content-Security-Policy_ HTTP header instead
  //     because the _X-XSS-Protection_ header has been deprecated by many modern
  //     browsers.
  //   ],
  // ),
  // (
  //   key: "COBO",
  //   long: "Corporate-Owned, Business-Only (Device Policy)",
  // ),
  // (
  //   key: "COPE",
  //   long: "Corporate-Owned, Personally-Enabled (Device Policy)",
  // ),
  // (
  //   key: "BYOD",
  //   long: "Bring Your Own Device",
  // ),
  // (
  //   key: "CYOD",
  //   long: "Choose Your Own Device",
  // ),
  // (
  //   key: "MFA",
  //   long: "Multi-Factor Authentication",
  // ),
  // (
  //   key: "IRP",
  //   long: "Incident Response Plan",
  // ),
  // (
  //   key: "PEP",
  //   long: "Policy Enforcement Point",
  // ),
  // (
  //   key: "RBAC",
  //   long: "Role-Based Access Control",
  // ),
  // (
  //   key: "PBQ",
  //   long: "Performance Based Question",
  //   description: [
  //     A type of exam question found on CompTIA exams.
  //     For examples, see
  //     #link("https://www.comptia.org/en-us/resources/test-policies/exam-development/performance-based-questions-explained/", [here]).
  //   ]
  // ),
  // (
  //   key: "Honeypot",
  //   description: [
  //     Anything that is designed to attract and deceive potential attackers.
  //     - Purpose is to monitor, detect, and study unauthorized access or cyber
  //       attacks while diverting them away from critical systems or assets.
  //     - Typically a single, fake system.
  //   ],
  // ),
  // (
  //   key: "Honeynet",
  //   description: [
  //     A network of interconnected honeypots and other security mechanisms
  //     designed to simulate a controlled and isolated environment that attracts
  //     and traps potential attackers.
  //   ],
  // ),
  // (
  //   key: "Honeyfile",
  //   description: [
  //     A type of honeypot designed to lure attackers who are seeking to
  //     steal sensitive or valuable files and data.
  //     - Mimic real files or data, often with enticing names or content.
  //     - Purpose is to educate about attackers and their methods and tactics.
  //   ],
  // ),
  // (
  //   key: "Honeytoken",
  //   description: [
  //     Like a honeyfile but has the purpose to catch malicious actors.
  //     - Contains a "marker" which can be used to track the malicious actor.
  //   ],
  // ),
  // (
  //   key: "AUP",
  //   long: "Acceptable Use Policy",
  // ),
  // (
  //   key: "ISP",
  //   long: "Information Security Policy",
  // ),
  // (
  //   key: "BCP",
  //   long: "Business Continuity Plan",
  // ),
  // (
  //   key: "DRP",
  //   long: "Disaster Recovery Plan",
  // ),
  // (
  //   key: "SDLCP",
  //   long: "Software Development Life-Cycle Policy",
  // ),
  // (
  //   key: "CMP",
  //   long: "Change Management Policy",
  // ),
  // (
  //   key: "CIA",
  //   long: "Confidentiality Integrity Availability"
  // ),
  // (
  //   key: "SLA",
  //   long: "Service-Level Agreement"
  // ),
  // (
  //   key: "MOA",
  //   long: "Memorandum Of Agreement"
  // ),
  // (
  //   key: "MOU",
  //   long: "Memorandum Of Understanding"
  // ),
  // (
  //   key: "MSA",
  //   long: "Master Service Agreement"
  // ),
  // (
  //   key: "WO",
  //   long: "Work Order"
  // ),
  // (
  //   key: "SOW",
  //   long: "Statement Of Work"
  // ),
  // (
  //   key: "NDA",
  //   long: "Non-Disclosure Agreement"
  // ),
  // (
  //   key: "BPA",
  //   long: "Business Partner Agreement"
  // ),
)
