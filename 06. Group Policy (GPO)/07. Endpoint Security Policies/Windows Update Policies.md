<h1 align="center"> Configure Windows Update, Maintenance Schedule & Deadline </h1>


---


### Architecture Flow:

````mermaid
flowchart TB

    %% WINDOWS SERVER INFRASTRUCTURE
    subgraph LAB["🌐 VMware Host-Only Network — 192.168.10.0/24"]
        direction TB

        subgraph SERVER["🖥️ DC01 — Windows Server 2025 — 192.168.10.10"]
            direction LR

            AD("🔐 Active Directory & DNS<br/>netlab.com")
            GPMC("⚙️ Group Policy<br/>Management")
            GPO("📋 GPO_Windows_Update_Policy")
            CONFIG("📅 Update Configuration<br/>──────────────<br/>Saturday 02:00 AM<br/>Active Hours: 08:00–18:00<br/>Quality Deadline: 7 Days<br/>Feature Deadline: 14 Days<br/>Restart Grace: 2 Days")

            AD ~~~ GPMC
            GPMC --> GPO --> CONFIG
        end

        OU("📁 Workstations-Update-Lab OU<br/>CLIENT01 Computer Account")

        subgraph CLIENT["💻 CLIENT01 — Windows 11 — 192.168.10.11"]
            direction LR

            GP("⚙️ Group Policy Client<br/>Retrieve & Apply Policy")
            UPDATE("🔄 Windows Update Agent")
            VERIFY("📋 Policy Verification<br/>gpupdate /force<br/>gpresult /r")

            GP --> UPDATE --> VERIFY
        end

        SERVER -->|"GPO Linked"| OU
        OU -->|"Apply Policy"| CLIENT
    end

    %% WINDOWS UPDATE PROCESS
    LAB -->|"Check for Updates"| SOURCE

    SOURCE{"☁️ Update Source<br/>Reachable?"}

    SOURCE -->|"No"| WAIT("⏳ Policy Applied<br/>Waiting for Update Access")
    SOURCE -->|"Yes"| DOWNLOAD("📥 Download & Install<br/>Available Updates")

    DOWNLOAD --> RESTART{"Restart Required?"}

    RESTART -->|"No"| DONE(["✅ Update Completed"])
    RESTART -->|"Yes"| SCHEDULE("🕒 Restart Scheduling<br/>Active Hours & Deadlines")

    SCHEDULE -->|"After Restart"| DONE

    %% NODE STYLING
    classDef server fill:#dbeafe,stroke:#2563eb,color:#1e3a8a,stroke-width:2px
    classDef policy fill:#ede9fe,stroke:#8b5cf6,color:#4c1d95,stroke-width:2px
    classDef client fill:#cffafe,stroke:#0891b2,color:#164e63,stroke-width:2px
    classDef process fill:#ccfbf1,stroke:#0d9488,color:#134e4a,stroke-width:2px
    classDef decision fill:#fef3c7,stroke:#d97706,color:#78350f,stroke-width:2px
    classDef warning fill:#fee2e2,stroke:#dc2626,color:#7f1d1d,stroke-width:2px
    classDef success fill:#dcfce7,stroke:#16a34a,color:#14532d,stroke-width:2px

    %% APPLY NODE COLORS
    class AD,GPMC server
    class GPO,CONFIG,OU policy
    class GP,UPDATE,VERIFY client
    class DOWNLOAD,SCHEDULE process
    class SOURCE,RESTART decision
    class WAIT warning
    class DONE success

    %% CONTAINER STYLING
    style LAB fill:transparent,stroke:#64748b,stroke-width:2px
    style SERVER fill:transparent,stroke:#3b82f6,stroke-width:2px
    style CLIENT fill:transparent,stroke:#06b6d4,stroke-width:2px

    %% CONNECTION STYLING
    linkStyle default stroke:#94a3b8,stroke-width:1.8px
````


---



## Open Group Policy Management

On **Windows Server** -> Open **Server Manager**:

<img width="1917" height="885" alt="image" src="https://github.com/user-attachments/assets/beeffdde-9ad3-4d47-b370-57b17e004a95" />


<img width="1917" height="691" alt="image" src="https://github.com/user-attachments/assets/1388cddb-f128-42b0-8bdd-c7e5c9467590" />



In this we will create a separate GPO, rather than changing Default Domain Policy or Default Domain Controllers Policy.



## Create the Windows Update GPO

``Right-click`` **Group Policy Objects**, then select **New** and enter:
````
GPO_Windows_Update_Policy 
````

<img width="1917" height="785" alt="image" src="https://github.com/user-attachments/assets/08325248-f317-4188-a83b-548c2caa8bff" />


<img width="485" height="217" alt="image" src="https://github.com/user-attachments/assets/b9be5574-30fb-4ade-84ad-1d171666d28d" />


Now we was created the new GPO.


---

## Configuration automatic Windows Update Installation

``Right-click`` it and select **Edit**:

<img width="1917" height="820" alt="image" src="https://github.com/user-attachments/assets/3faf8297-daac-4d8d-bb02-29bb9df14bcc" />


Navigate to:
````
Computer Configuration
└── Policies
    └── Administrative Templates
        └── Windows Components
            └── Windows Update
                └── Manage end user experience
                    └── Configure Automatic Updates
````

<img width="1167" height="846" alt="image" src="https://github.com/user-attachments/assets/e12c08fe-7dab-4106-9cb0-6049e2d953b0" />



<img width="1912" height="832" alt="image" src="https://github.com/user-attachments/assets/85bd548d-463a-4383-ae7d-2c9f375e0e29" />



Then ``Double-click`` **Configure Automatic Updates**, then select select **Enabled** and configure:

| Option | Value |
| :--- | :--- |
| **Policy state** | Enabled |
| **Configure automatic updating** | 4 - Auto download and schedule the install |
| **Scheduled install day** | Every Saturday |
| **Scheduled install time** | ``02:00`` |

<img width="1912" height="875" alt="image" src="https://github.com/user-attachments/assets/162a26dd-ec65-4800-b017-dfec28d532ed" />


<img width="1917" height="870" alt="image" src="https://github.com/user-attachments/assets/0ccb2f76-d4b6-413e-9ec6-2be286351479" />



NNow it finished to **Enabled**.


---


## Configure active hours (computer working hours)


This tells Windows when the computer is normally in use, helping prevent disruptive automatic restarts.


Still inside the same **GPO editor**, then navigate to:
````
Computer Configuration
└── Policies
    └── Administrative Templates
        └── Windows Components
            └── Windows Update
                └── Manage end user experience
                    └── Turn off auto-restart for updates during active hours
````
Then `Double-Click` on **Turn off auto-restart for updates during active hours**:

<img width="1167" height="846" alt="image" src="https://github.com/user-attachments/assets/e12c08fe-7dab-4106-9cb0-6049e2d953b0" />


<img width="1907" height="890" alt="image" src="https://github.com/user-attachments/assets/ce08bdfa-9bd1-4844-b420-5b604512a38d" />



| Setting | Value |
| :--- | :--- |
| **Policy** | Enabled |
| **Active hours start** | ``8 AM`` |
| **Active hours end** | ``6 PM`` |


<img width="1911" height="924" alt="image" src="https://github.com/user-attachments/assets/2f3583a2-ae51-4687-80e5-478d32020b95" />


<img width="1830" height="856" alt="image" src="https://github.com/user-attachments/assets/6a39843e-0367-48c3-8160-fa486de47919" />


Now we was **Enabled** it.



---



## Configure the Windows Update deadline

This is where we specify how long computers can delay completing updates.

In the same Windows Update **GPO editor**, navigate to:
````
Computer Configuration
└── Policies
    └── Administrative Templates
        └── Windows Components
            └── Windows Update
                └── Manage end user experience
````

Then look on:
- **Specify deadline for automatic updates and restarts for quality update**
- **Specify deadline for automatic updates and restarts for feature update**


<img width="1910" height="860" alt="image" src="https://github.com/user-attachments/assets/1e896edb-c755-492c-aded-266d436cc699" />



### Configure security /quality update

``Double-click`` **Specify deadline for automatic updates and restarts for quality update**, then select **Enabled** and config:

| Setting | Value |
| :--- | :--- |
| **Quality Update Deadline** | 7 days |
| **Restart grace period** | 2 days |


<img width="850" height="791" alt="image" src="https://github.com/user-attachments/assets/6e452be6-62fd-4d9a-8bcb-8dc81ad6831b" />


<img width="1772" height="830" alt="image" src="https://github.com/user-attachments/assets/f48d6fab-892f-4896-86a3-4caad6621fca" />


Now we completed.


### Configure feature updates

``Double-click`` **Specify deadline for automatic updates and restarts for feature update**, Select **Enabled** and config:

| Setting | Value |
| :--- | :--- |
| **Deadline (days)** | ``14`` |
| **Grace period (days)** | ``2`` |

<img width="852" height="792" alt="image" src="https://github.com/user-attachments/assets/1669b875-1bd5-41d2-a05c-fb50d4ce5f86" />


<img width="1796" height="838" alt="image" src="https://github.com/user-attachments/assets/ea83200f-7386-4427-81e3-5fbd24ec1a3e" />



Now we completed to configure it.


How this work:
````mermaid
flowchart TD
    A["Client discovers update"] --> B["Deadline countdown starts"]
    B --> C["Update installs"]
    C --> D{"Restart required?"}
    
    D -- "Yes" --> E["Grace period countdown starts"]
    D -- "No" --> F["Process Complete"]
    
    E --> G{"Effective deadline reached?"}
    B --> G
    
    G -- "Yes (Expired)" --> H["Automatic restart can occur<br/>(even during active hours)"]
    G -- "No" --> I["Wait / Continue working"]
    
    %% Styling
    classDef startEnd fill:#1e3a8a,stroke:#3b82f6,stroke-width:2px,color:#fff;
    classDef process fill:#2d3748,stroke:#4a5568,stroke-width:2px,color:#fff;
    classDef decision fill:#b45309,stroke:#f59e0b,stroke-width:2px,color:#fff;
    classDef alert fill:#991b1b,stroke:#ef4444,stroke-width:2px,color:#fff;
    
    class A,F startEnd;
    class B,C,E,I process;
    class D,G decision;
    class H alert;
````





---


## Link the GPO to your Windows 11 computer


On **Windows Server**, open **Server Manager** → **Tools** → **Active Directory Users and Computers**:

<img width="1917" height="867" alt="image" src="https://github.com/user-attachments/assets/f076dd60-a372-43d0-a1db-ecffcad3de16" />



Then ``Right-click`` on ``netlab.com`` domain, then select **New** → **Organizational Unit**:

<img width="1451" height="727" alt="image" src="https://github.com/user-attachments/assets/6a895ac4-d90b-4328-9026-e3b7ec864b96" />


Then name it:
````
Workstations-Update-Lab
````
<img width="537" height="471" alt="image" src="https://github.com/user-attachments/assets/003cf818-927c-43c7-9f56-9f97a75bf078" />



Then ``Right-click`` the **CLIENT01** computer object, and select **Move**:

<img width="1471" height="627" alt="image" src="https://github.com/user-attachments/assets/00e3bebf-2d68-4e70-b72d-a0a8ba2a51d2" />


<img width="391" height="402" alt="image" src="https://github.com/user-attachments/assets/c359bafb-9fcc-4a8e-a24f-f1cfb5cd206b" />


<img width="1088" height="592" alt="image" src="https://github.com/user-attachments/assets/40fb2e13-b8e1-48fd-93cb-2e01c694b9c3" />


Now we see our windows 11 computer.



### Link the Windows Update GPO


Return to **Group Policy Management**, then find the **OU** that containing **CLIENT01**, then ``Right-click`` the OU and Select **Link an Existing GPO**:

<img width="1336" height="732" alt="image" src="https://github.com/user-attachments/assets/3ca186b9-d1c7-422d-95e0-8ce9c0a0b2f4" />



Then select `GPO_Windows_Update_Policy`:

<img width="562" height="547" alt="image" src="https://github.com/user-attachments/assets/2735e9ca-9011-45fb-a305-2ca2084948fc" />


<img width="1917" height="626" alt="image" src="https://github.com/user-attachments/assets/64fffb50-ac7d-401c-8864-2689ee4269cf" />


Now we see our link GPO.



---


## Apply Group Policy to CLIENT01

Now switch to our **Windows 11**.


### Apply the update policy

In this login to our use into **CLIENT01**.


So in this I login to my user **Ronaldo**:


<img width="1916" height="923" alt="image" src="https://github.com/user-attachments/assets/687bcd18-0306-406f-b314-74e1371cd50c" />


<img width="1917" height="940" alt="image" src="https://github.com/user-attachments/assets/57e9dc3f-0f30-4aad-ab55-6fafce018569" />



In this open **PowerShell** as **Admin** and enter admin credential:

<img width="450" height="550" alt="image" src="https://github.com/user-attachments/assets/24b8d55f-a145-4dd0-b1e4-cf0428c14e36" />


Then enter:
````ps1
gpupdate /force
````

<img width="471" height="141" alt="image" src="https://github.com/user-attachments/assets/49069f16-7df4-43b0-acad-2ddf5703fa68" />




### Verify the applied GPO

Enter:
````ps1
gpresult /scope computer /r
````
<img width="792" height="862" alt="image" src="https://github.com/user-attachments/assets/d8eeabda-aac1-4ace-aa4a-888331719440" />



Now we got successful.




### Check all Windows Update settings 


Press `Windows + I`, then select **Windows Update**:

<img width="1917" height="842" alt="image" src="https://github.com/user-attachments/assets/8d086df7-6667-4011-88c0-fe127c87c298" />


<img width="1917" height="891" alt="image" src="https://github.com/user-attachments/assets/21a93190-ce64-422b-b49d-472a100ccce7" />


<img width="1916" height="857" alt="image" src="https://github.com/user-attachments/assets/1517b9c1-d882-40c5-9040-8a2274037843" />



Now we got successful to onfigure **Windows Update Policy**.




---------


