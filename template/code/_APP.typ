#let APP = (
  CONSTANTS: (
    DEFAULT_CONFIG_DIR: "../../config/",
    COMMA_SPACE_DELIMITER: ", ",
    COMPLIANCE_STANDARD: "IEEE SRS 830-1998",
  ),
  KEYS: (
    INTRODUCTION: ("purpose", "conventions", "audience", "scope", "references"),
    DESCRIPTION: ("user-classes", "environment", "constraints", "user-documentation", "assumptions"),
    REQUIREMENTS: ("performance", "safety", "security", "quality", "business"),
    ANALYSIS_MODELS: ("dfd", "class", "state", "er"),
    INTERFACE_TYPES: ("user", "hardware", "software", "communications"),
  ),
  DATA: (
    ieee-830-criteria: (
      (id: "1", criterion: "Correctness", description: "Does the SRS correctly represent the system's requirements?"),
      (
        id: "2",
        criterion: "Unambiguity",
        description: "Is every requirement statement subject to only one interpretation?",
      ),
      (id: "3", criterion: "Completeness", description: "Are all significant requirements included?"),
      (id: "4", criterion: "Consistency", description: "Do requirements conflict with each other?"),
      (id: "5", criterion: "Ranking for Importance/Stability", description: "Are requirements prioritized?"),
      (id: "6", criterion: "Verifiability", description: "Can every requirement be tested?"),
      (id: "7", criterion: "Modifiability", description: "Is the SRS structure easy to change?"),
      (id: "8", criterion: "Traceability", description: "Can the origin of each requirement be found?"),
    ),
  ),
  TEXT: (
    "coverpage": (
      "documenttype": "Software Requirements Specification",
    ),
    "default-interfaces": (
      ("User Interfaces", "user", "default-user-interfaces"),
      ("Hardware Interfaces", "hardware", "default-hardware-interfaces"),
      ("Software Interfaces", "software", "default-software-interfaces"),
      ("Communications Interfaces", "communications", "default-communications-interfaces"),
      ("Other Interfaces", none, "default-other-interfaces"),
    ),
    "product-functions-default": [
      _Describe the major functions of the product. Focus on what the product does, rather than how it does it. This section should provide a base for the functional requirements specified later in section 5._
    ],
    "default-user-interfaces": [
      _Describe the logical characteristics of each interface between the software product and the users. This includes sample screen images, any GUI standards or product family style guides that are to be followed, screen layout constraints, standard buttons and functions (e.g., help) that will appear on every screen, keyboard shortcuts, error message display standards, and so on._
    ],
    "default-hardware-interfaces": [
      _Describe the logical and physical characteristics of each interface between the software product and the hardware components of the system. This may include the supported device types, the nature of the data and control interactions between the software and the hardware, and communication protocols to be used._
    ],
    "default-software-interfaces": [
      _Describe the connections between this product and other specific software components (name and version), including databases, operating systems, tools, libraries, and integrated commercial components. Identify the data items or messages coming into the system and going out and describe the purpose of each._
    ],
    "default-communications-interfaces": [
      _Describe the requirements associated with any communications functions needed by this product, including e-mail, web browser, network communications protocols, FTP, and so on. Identify any communication security or encryption issues, data transfer rates, and synchronization mechanisms._
    ],
    "default-other-interfaces": [
      _Describe the requirements for any other interfaces not covered above._
    ],
    "purpose": [
      _Identify the product whose software requirements are specified in this document, including the revision or release number. Describe the scope of the product that is covered by this SRS, particularly if this SRS describes only part of the system or a single subsystem._
    ],
    "conventions": [
      _Describe any standards or typographical conventions that were followed when writing this SRS, such as fonts or highlighting that have special meaning. For example, state whether priorities for higher-level requirements are assumed to be inherited by detailed requirements, or whether every requirement statement has its own priority._
    ],
    "audience": [
      _Describe the different types of reader that the document is intended for, such as developers, project managers, marketing staff, users, testers, and documentation writers. Describe what the rest of this SRS contains and how it is organized. Suggest a sequence for reading the document, beginning with the overview sections and proceeding through the sections that are most pertinent to each reader type._
    ],
    "scope": [
      _Provide a short description of the software being specified and its purpose, including relevant benefits, objectives, and goals. Relate the software to corporate goals or business strategies. If a separate vision and scope document is available, refer to it rather than duplicating its contents here._
    ],
    "perspective": [
      _Describe the context and origin of the product being specified in this SRS. For example, state whether the product is a follow-on member of a product family, a replacement for certain existing systems, or a new, self-contained product. If the SRS defines a component of a larger system, relate the requirements of that larger system to the functionality of this software and identify interfaces between the two. A simple diagram that shows the major components of the larger system, interconnections, and external interfaces can be very helpful._
    ],
    "user-classes": [
      _Identify the various user classes that you anticipate will use this product. User classes may be differentiated based on frequency of use, subset of product functions used, technical expertise, security or privilege levels, educational level, or experience. Describe the pertinent characteristics of each user class. Certain requirements may pertain only to certain user classes. Distinguish the most favored user classes from those who are less important to satisfy._
    ],
    "environment": [
      _Describe the environment in which the software will operate, including the hardware platform, operating system and versions, and any other software components or applications with which it must peacefully coexist._
    ],
    "constraints": [
      _Describe any items or issues that will limit the options available to the developers. These might include: corporate or government policies; hardware limitations (timing requirements, memory constraints); interfaces to other applications; specific technologies, tools, and databases to be used; parallel operations; language requirements; communications protocols; security considerations; design conventions or programming standards (for example, if the customer's organization will be responsible for maintaining the delivered software)._
    ],
    "constraints-instr": [
      _Define any other requirements not covered elsewhere in the SRS. This may include database requirements, internationalization requirements, legal requirements, reuse objectives for the project, and so on. Add any sections that are pertinent to the project._
    ],
    "user-documentation": [
      _List the user documentation components (such as user manuals, on-line help, and tutorials) that will be delivered along with the software. Identify any known user documentation delivery formats or standards._
    ],
    "assumptions": [
      _List any assumed factors (as opposed to known facts) that could affect the requirements stated in the SRS. These could include third-party or commercial components that you plan to use, issues around the development or operating environment, or constraints. The project could be affected if these assumptions are incorrect, are not shared, or change. Also identify any dependencies the project has on external factors, such as software modules that another project is developing or real-world data attachments._
    ],
    "references": [
      _List any other documents or Web addresses to which this SRS refers. These may include user interface style guides, contracts, standards, system requirements specifications, use case documents, or a vision and scope document. Provide enough information so that the reader could access a copy of each reference, including title, author, version number, date, and source or location._
    ],
    "glossary-instr": [
      _Define all the terms, acronyms, and abbreviations needed to properly interpret the SRS. This information may be provided by reference to one or more glossaries, such as the Project Glossary and Repository._
    ],
    "default-system-features": [
      _This template illustrates organizing the functional requirements for the product
      by system features — the major services provided by the product. You may prefer to
      organize this section by use case, mode of operation, user class, object class,
      functional hierarchy, or combinations of these, whatever makes the most logical
      sense for your product._
    ],
    "abstract": [
      _This document defines the software requirements for the project. It describes the scope, interfaces, features, and non-functional requirements in detail, following the IEEE 830-1998 standard._
    ],
    "performance": [
      _Identify any performance requirements for the product, such as the number of simultaneous users, the number of transactions per second, and the response time. These should be stated in quantitative, verifiable terms._
    ],
    "safety": [
      _Specify those requirements that are concerned with possible loss, damage, or harm that could result from the use of the product. Define any safeguards or actions that must be taken, as well as any potentially dangerous actions that must be prevented. Identify any safety certifications, policies, or regulations to which the product must conform._
    ],
    "security": [
      _Specify any requirements regarding security or privacy issues surrounding use of the product or protection of the data used or created by the product. Define any user identity authentication requirements. Refer to any external policies or regulations regarding security. Define any security or privacy certifications that must be satisfied._
    ],
    "quality": [
      _Specify any additional software quality characteristics for the product that will be important to either the customers or the developers. Some to consider are: adaptability, availability, correctness, flexibility, interoperability, maintainability, portability, reliability, reusability, robustness, testability, and usability. Write these to be specific, quantitative, and verifiable._
    ],
    "business": [
      _List any operating principles about the product, such as which individuals or roles can perform which functions under specific circumstances. These are not software requirements in themselves, but they may influence the product functionality._
    ],
    "analysis-models-intro": [
      _This appendix may include any relevant analysis models, such as data flow diagrams, class diagrams, state-transition diagrams, or entity-relationship diagrams._
    ],
    "dfd": [
      _Provide Data Flow Diagrams (DFDs) that describe the logical flow of data through the system._
    ],
    "class": [
      _Provide Class Diagrams that describe the static structure of the system's objects and their relationships._
    ],
    "state": [
      _Provide State-Transition Diagrams that describe the dynamic behavior of the system in response to events._
    ],
    "er": [
      _Provide Entity-Relationship Diagrams (ERDs) that describe the data architecture of the system._
    ],
    "tbd-intro": [
      _This appendix provides a summary of all items in the SRS that are currently marked "TBD" (To Be Determined). Each TBD item is uniquely identified and assigned to an individual for resolution by a target date._
    ],
    "rubric-intro": [
      _This rubric provides a self-assessment of the SRS against the IEEE 830-1998 standard criteria._
    ],
    "rubric-audit-placeholder": [
      _Map source files or modules to the functional requirements they implement:_
    ],
    "rubric-audit-feature-placeholder": [
      _Add [[feature]] entries to config to populate the audit table._
    ],
    "defaults": (
      "author": (
        "name": "Author Name",
        "email": "author@example.com",
        "affiliation": "Organization",
        "corresponding": true,
      ),
    ),
    "headings": (
      "1-COVER": (
        "title": "Software Requirements Specification",
      ),
      "2-TABLE_OF_CONTENTS": (
        "main": "Table of Contents",
      ),
      "3-INTRODUCTION": (
        "main": "Introduction",
        "purpose": "Purpose",
        "conventions": "Document Conventions",
        "audience": "Intended Audience and Reading Suggestions",
        "scope": "Product Scope",
        "references": "References",
      ),
      "4-DESCRIPTION": (
        "main": "Overall Description",
        "perspective": "Product Perspective",
        "functions": "Product Functions",
        "user-classes": "User Classes and Characteristics",
        "environment": "Operating Environment",
        "constraints": "Design and Implementation Constraints",
        "user-documentation": "User Documentation",
        "assumptions": "Assumptions and Dependencies",
      ),
      "5-INTERFACES": (
        "main": "External Interface Requirements",
        "user": "User Interfaces",
        "hardware": "Hardware Interfaces",
        "software": "Software Interfaces",
        "communications": "Communications Interfaces",
        "other": "Other Interfaces",
      ),
      "6-SYSTEM_FEATURES": (
        "main": "System Features",
      ),
      "7-REQUIREMENTS": (
        "main": "Requirements",
        "performance": "Performance Requirements",
        "safety": "Safety Requirements",
        "security": "Security Requirements",
        "quality": "Software Quality Attributes",
        "business": "Business Rules",
        "functional": "Functional Requirements",
      ),
      "8-EXTRANEOUS_CONSTRAINTS": (
        "main": "Other Requirements",
      ),
      "9-GLOSSARY": (
        "main": "Appendix A: Glossary",
      ),
      "10-ANALYSIS_MODELS": (
        "main": "Appendix B: Analysis Models",
        "dfd": "Data Flow Diagrams",
        "class": "Class Diagrams",
        "state": "State-Transition Diagrams",
        "er": "Entity-Relationship Diagrams",
      ),
      "11-TO_BE_DETERMINED": (
        "main": "Appendix C: To Be Determined List",
      ),
      "12-RUBRIC": (
        "main": "IEEE 830-1998 Compliance Rubric",
        "completeness": "SRS Structure Completeness",
        "quality": "Quality Criteria",
        "audit": "Functional Requirements Audit",
        "traceability": "Implementation Traceability",
        "summary": "Compliance Summary",
      ),
    ),
  ),
)

