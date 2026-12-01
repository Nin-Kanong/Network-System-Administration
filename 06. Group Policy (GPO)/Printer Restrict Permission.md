



---


### Assign positions to your existing users

| Department | Name | Role | Access Level |
| :--- | :--- | :--- | :--- |
| **Sales** | Zinedine Zidane | Sales Manager | 24/7 |
| | James Rodriguez | Sales Supervisor | Restricted |
| | Yan Diomande | Sales Staff | Restricted |
| **Finance** | Toni Kroos | Finance Manager | 24/7 |
| | Luka Modric | Accountant | Restricted |
| | Dani Carvajal | Bill Collector | Restricted |
| **HR** | Sergio Ramos | HR Manager | 24/7 |
| | Raphael Varane | HR Supervisor | Restricted |
| | Pe Pe | HR Staff | Restricted |
| **IT** | Vieira Marcelo | IT Manager — confirmed | 24/7 |
| | Cristiano Ronaldo | IT Specialist | Restricted |
| | Gareth Bale | IT Support | *(Not specified)* |




<img width="119" height="150" alt="download" src="https://github.com/user-attachments/assets/cc45057e-3b18-4624-a45f-05bd0745ca16" />






### Configure Active Directory


<img width="1911" height="881" alt="image" src="https://github.com/user-attachments/assets/b060664a-05f5-4ee0-8c5d-27a30a222f89" />


<img width="1502" height="691" alt="image" src="https://github.com/user-attachments/assets/4979740d-cdab-4110-8fea-07e7ec01963b" />


<img width="511" height="677" alt="image" src="https://github.com/user-attachments/assets/46a611ec-4d52-4b8c-801c-cca52456f7d6" />


Then click **Ok**.

Then repeat.


---



### Configure your existing GG_Management group

**NetLab Company** → **Groups** → **GG_Management**, then ``Right-click`` on **GG_Management** → **Properties** → **Members** → **Add**:

Then add:
````
Vieira Marcelo; Sergio Ramos; Toni Kroos; Zinedine Zidane
````
<img width="1717" height="820" alt="image" src="https://github.com/user-attachments/assets/b5b0ff34-dbe9-4ee0-bcaa-3bdf8fe5534c" />



<img width="500" height="572" alt="image" src="https://github.com/user-attachments/assets/1526b972-560a-4eb3-aca6-cc0ad2d948a0" />



<img width="570" height="317" alt="image" src="https://github.com/user-attachments/assets/55921b64-ef98-45b6-8d98-3d0fc3d8e1bb" />



Then repeat it again.



<img width="497" height="571" alt="image" src="https://github.com/user-attachments/assets/60464691-d985-40e0-b6d2-4695b12e8feb" />



Now we got 
---


### Create three new security groups

``Right-click`` our existing **Groups** OU → **New** → **Group**.

Create the following three groups:

| Group Name | Group Scope | Group Type | Description / Purpose |
| :--- | :--- | :--- | :--- |
| **GG_Print_Employees** | Global | Security | Contains employees with restricted printing. |
| **DL_Print_Managers** | Domain Local | Security | *(Not specified)* |
| **DL_Print_Employees** | Domain Local | Security | *(Not specified)* |

<img width="1462" height="792" alt="image" src="https://github.com/user-attachments/assets/ed9874d4-8d57-4082-bc55-696a321243ab" />


<img width="545" height="507" alt="image" src="https://github.com/user-attachments/assets/d47a3d75-3451-4723-8267-747a6fcc9a57" />


Then do it like above, ``Right-click`` our existing **Groups** OU → **New** → **Group**.

Then create:
````
DL_Print_Managers
````
<img width="537" height="507" alt="image" src="https://github.com/user-attachments/assets/528137a0-d7e2-4d26-9a28-980207048a67" />



Then, Then do it like above, ``Right-click`` our existing **Groups** OU → **New** → **Group**, then enter:

````
DL_Print_Employees
````

<img width="547" height="500" alt="image" src="https://github.com/user-attachments/assets/096fd897-b9eb-441e-a1dd-f4e3cadc1c80" />



<img width="1485" height="681" alt="image" src="https://github.com/user-attachments/assets/efa479ef-7e53-46b3-a938-e7206e708004" />



Now we completed all.


---



### Add the eight employees to GG_Print_Employees

``Right-click`` **GG_Print_Employees** → **Properties** → **Members** → **Add**:
Here is the list of employees formatted as a table for your convenience:

| # | Employee Name |
| :--- | :--- |
| 1 | James Rodriguez |
| 2 | Yan Diomande |
| 3 | Luka Modric |
| 4 | Dani Carvajal |
| 5 | Raphael Varane |
| 6 | Pe Pe |
| 7 | Cristiano Ronaldo |
| 8 | Gareth Bale |

<img width="955" height="547" alt="image" src="https://github.com/user-attachments/assets/1c2feaf0-0e60-47e8-adc1-42cfc9453b7b" />


<img width="400" height="450" alt="image" src="https://github.com/user-attachments/assets/faf0a973-d24f-42b5-a27f-cbbe7a2362f9" />


<img width="492" height="427" alt="image" src="https://github.com/user-attachments/assets/c2fd4607-c5e7-484c-9805-02c2966b9de8" />


<img width="400" height="461" alt="image" src="https://github.com/user-attachments/assets/081d741a-d9bb-4f6b-86fd-f9d4deaee60a" />

---


### Configure nested security groups

#### DL_Print_Managers

``Right-click`` **DL_Print_Managers** → **Properties** → **Members** → **Add**, then enter:
````
GG_Management
````

<img width="952" height="681" alt="image" src="https://github.com/user-attachments/assets/536bf777-b61b-42c2-b4e6-eed28ee6c908" />




<img width="401" height="455" alt="image" src="https://github.com/user-attachments/assets/6a5141ef-752d-4355-8238-19640106a68c" />


<img width="457" height="241" alt="image" src="https://github.com/user-attachments/assets/1bd52539-ffa2-49d6-a083-e2bea077a7ae" />


<img width="397" height="457" alt="image" src="https://github.com/user-attachments/assets/8b37e604-3c65-46ab-a97b-31a21e9e8833" />


---


#### DL_Print_Employees

``Right-click`` **DL_Print_Employees** → **Properties** → **Members** → **Add**, then enter:
````
GG_Print_Employees
````

<img width="956" height="567" alt="image" src="https://github.com/user-attachments/assets/a7739679-6012-4c9f-a02d-781bf51845c7" />



<img width="401" height="447" alt="image" src="https://github.com/user-attachments/assets/1c8e2032-62c9-40c0-8533-500fec63cdce" />


<img width="457" height="256" alt="image" src="https://github.com/user-attachments/assets/251c8303-a20a-42f8-941e-ff3dbe0ea756" />


<img width="405" height="455" alt="image" src="https://github.com/user-attachments/assets/7190a2b9-08ca-4f20-b226-3579cd423ce6" />


----



## Part 2 — Install and configure Print Server

### Install Print and Document Services

Click on **Add Roles and Features**:

<img width="1917" height="871" alt="image" src="https://github.com/user-attachments/assets/e8e201a3-5ead-4012-8f59-45907e5b3517" />


<img width="982" height="696" alt="image" src="https://github.com/user-attachments/assets/a3f97c66-499d-4072-85d7-9cc5acca9d55" />


<img width="967" height="697" alt="image" src="https://github.com/user-attachments/assets/09c132b9-085d-4e22-bff8-d1ecd4afcfb8" />


<img width="970" height="695" alt="image" src="https://github.com/user-attachments/assets/8da366fe-3eea-4f66-acd6-68f55758f4b8" />


<img width="977" height="701" alt="image" src="https://github.com/user-attachments/assets/4172c343-baea-4467-b8d7-423dfef88e2a" />


<img width="517" height="541" alt="image" src="https://github.com/user-attachments/assets/7018724e-8a9f-4f00-8975-32f20b3a8aee" />


<img width="977" height="696" alt="image" src="https://github.com/user-attachments/assets/ab00ac23-c4ad-4689-b575-2d445f992498" />


<img width="987" height="697" alt="image" src="https://github.com/user-attachments/assets/04c4959f-3c25-4a31-b2c3-41150995947a" />


<img width="972" height="696" alt="image" src="https://github.com/user-attachments/assets/ca0e9a38-84ea-4ead-93e1-8112256e7ffb" />


<img width="977" height="702" alt="image" src="https://github.com/user-attachments/assets/f16b93a9-3833-4ce7-b273-315f73d03ed8" />


<img width="972" height="692" alt="image" src="https://github.com/user-attachments/assets/240a5f13-05e2-45fb-9e7a-69f966ff2499" />


Now we see it start installed:

<img width="975" height="695" alt="image" src="https://github.com/user-attachments/assets/8eb0dab1-e26a-49e6-87b4-6e6a72e412c5" />


In this just wait a few minute until it completed.


<img width="975" height="702" alt="image" src="https://github.com/user-attachments/assets/c0528be9-7da7-456b-a7c0-c19bdcf198ce" />



Now after waiting a few minute, now it complete.

---



### Open Print Management

<img width="1917" height="875" alt="image" src="https://github.com/user-attachments/assets/9472e89b-1ac1-4e59-add7-940ecebfc5b3" />



Then navigate to:
````
Print Management
└── Custom Filters
└── Print Servers
    └── DC01 (local)
        ├── Drivers
        ├── Forms
        ├── Ports
        └── Printers
````

<img width="1907" height="863" alt="image" src="https://github.com/user-attachments/assets/fe217a08-9355-4d26-aa0a-7853beeef185" />


Now we see this.

---


### Create a virtual printer port

``Right-click`` on **Ports** → **Add Port**:

<img width="1005" height="647" alt="image" src="https://github.com/user-attachments/assets/83618961-660a-4421-8c62-da1ceb69016f" />


<img width="502" height="302" alt="image" src="https://github.com/user-attachments/assets/b65bbc59-9438-4082-a429-ea43200724bd" />


Then enter port name:
````
NUL
````

<img width="497" height="307" alt="image" src="https://github.com/user-attachments/assets/c38ea88a-8679-4d56-ab3c-c8561715bde8" />


<img width="507" height="310" alt="image" src="https://github.com/user-attachments/assets/19add8d6-dba1-4d24-bc62-5b6572370985" />


<img width="982" height="492" alt="image" src="https://github.com/user-attachments/assets/ad0df720-9b5a-4db0-ad65-80d0dc24fd81" />


Now we completed to create new port.

----



### Create the Managers printer


``Right-click`` on **Printers** → **Add Printer**, then choose Add a new printer using an existing port.
























