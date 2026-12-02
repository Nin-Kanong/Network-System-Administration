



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



### Create PRN_COMPANY

Right-click Printers → Add Printer.

































































### Create the Managers printer


``Right-click`` on **Printers** → **Add Printer**:

<img width="757" height="636" alt="image" src="https://github.com/user-attachments/assets/7c63cebf-948c-422d-b902-2e78639c5765" />


Then choose **Add a new printer using an existing port**, then configure:

<img width="722" height="580" alt="image" src="https://github.com/user-attachments/assets/3f5bffff-0d2b-489a-bc39-07afd726ddc6" />



> **Note**: In this choose our port that we was created.

<img width="712" height="571" alt="image" src="https://github.com/user-attachments/assets/43e7c05c-1c28-4513-af61-480bbb052200" />


<img width="720" height="577" alt="image" src="https://github.com/user-attachments/assets/01aa9286-6ec3-44e2-aa23-c4041c468d37" />



<img width="717" height="572" alt="image" src="https://github.com/user-attachments/assets/23cb5b07-ca6b-4060-9c96-31f324f811cd" />



Then config it:

| Field | Value |
| :--- | :--- |
| **Printer name** | ``PRN_MANAGERS`` |
| **Share this printer** | Enabled (Checked) |
| **Share name** | ``PRN_MANAGERS`` |
| **Location** | ``NetLab Company`` |
| **Comment** | ``Unrestricted printing for managers`` |


<img width="717" height="572" alt="image" src="https://github.com/user-attachments/assets/8cdccf5a-d32b-4cf3-aeb5-1d22d50427ad" />



<img width="721" height="577" alt="image" src="https://github.com/user-attachments/assets/00b65dee-5d9e-4f91-87b6-e291de80fbc3" />



<img width="720" height="576" alt="image" src="https://github.com/user-attachments/assets/78b20759-0bc2-4b7e-a96e-a697bea155ce" />


> **Note**: In this we can uncheck it.

Now we finished.


---

### Create the Employees printer


Then repeat it like above.

<img width="721" height="577" alt="image" src="https://github.com/user-attachments/assets/be05dbb2-70cb-47bd-bbce-f004492bc7e1" />


<img width="725" height="585" alt="image" src="https://github.com/user-attachments/assets/ac87d9b0-5465-4da0-ba97-aba98caa4bfe" />



<img width="712" height="581" alt="image" src="https://github.com/user-attachments/assets/9eec1b9f-974a-485c-8e31-fafaa934dbd7" />


Then config it:

| Field | Value |
| :--- | :--- |
| **Printer name** | ``PRN_EMPLOYEES`` |
| **Share this printer** | Enabled (Checked) |
| **Share name** | ``PRN_EMPLOYEES`` |
| **Location** | ``NetLab Company`` |
| **Comment** | ``Restricted printing for employees`` |

<img width="712" height="580" alt="image" src="https://github.com/user-attachments/assets/a9c40b58-d3de-4c12-a72a-057624542c0d" />


<img width="721" height="577" alt="image" src="https://github.com/user-attachments/assets/db0df22d-38f1-4794-8a91-44363a9b4a27" />


<img width="727" height="582" alt="image" src="https://github.com/user-attachments/assets/e207e9a9-4867-47e3-90e7-06d1e72375ce" />


> **Note**: In this we can uncheck it.


Now we completed.



----





## Part 3: Restrict printer security permissions


### Configure PRN_MANAGERS permissions

Navigate to: 

````
Print Management
└── Print Servers
    └── DC01
        └── Printers
````

Then ``Right-click`` on **PRN_MANAGERS** → **Properties** → **Security**:

<img width="1917" height="855" alt="image" src="https://github.com/user-attachments/assets/2bd553e0-db6d-4ecb-9f71-fbf1b763223b" />


<img width="575" height="697" alt="image" src="https://github.com/user-attachments/assets/4139b41c-b260-4c0b-82d2-f972537068a8" />


Then add group:

<img width="577" height="696" alt="image" src="https://github.com/user-attachments/assets/7be4a81e-07f0-494f-9ae2-cbd7fa38a795" />


Then add:
````
DL_Print_Managers
````
Click **Check Names** → **OK**:

<img width="567" height="317" alt="image" src="https://github.com/user-attachments/assets/8b4a2ec9-6012-43db-b03b-b73042c60bb1" />


<img width="577" height="697" alt="image" src="https://github.com/user-attachments/assets/ffd8baed-5432-41b3-a495-b5d1da29fa08" />


Now we completed to config only the authorized managers and required administrative accounts should have access to this printer.


---


### Configure PRN_EMPLOYEES permissions

``Right-click`` **PRN_EMPLOYEES** → **Properties** → **Security**:

<img width="1917" height="887" alt="image" src="https://github.com/user-attachments/assets/975446a8-8d77-4927-9a55-3ae95a45f1f3" />


<img width="571" height="696" alt="image" src="https://github.com/user-attachments/assets/131650e2-51df-4924-9920-b120b3c9f737" />


<img width="575" height="692" alt="image" src="https://github.com/user-attachments/assets/089ac3c4-18f2-47d0-8e23-14725d266cff" />


Then add:
````
DL_Print_Employees
````
Click **Check Names** → **OK**:

<img width="575" height="687" alt="image" src="https://github.com/user-attachments/assets/442fcb14-ac9f-47a0-9d0d-99a21c5fac00" />


<img width="576" height="692" alt="image" src="https://github.com/user-attachments/assets/4b36ea05-9b58-4660-9069-2b241bbb926a" />


Now we completed to restricted normal employee.


---


## Part 4: Restrict printing time

### Configure Managers to print 24/7

``Right-click`` on **PRN_MANAGERS** → **Properties** → **Advanced**:

<img width="1917" height="870" alt="image" src="https://github.com/user-attachments/assets/453e1940-3f41-4e17-87a9-6240c4eea85c" />


Then config:

| Setting | Selection / Value |
| :--- | :--- |
| **Availability** | 🔘 **Always available** |
| **Priority** | `99` |
| **Spool print documents so program finishes printing faster** | 🔘 **Start printing immediately** |
| **Print directly to the printer** | ⚪ (Unchecked / Not selected) |


<img width="580" height="695" alt="image" src="https://github.com/user-attachments/assets/5e1868b5-253f-4789-a075-1b7e7c484565" />


Now we completed to config manager.

---


### Configure employees to stop printing at 6:30 PM

``Right-click`` on **PRN_EMPLOYEES** → **Properties** → **Advanced**:

<img width="1911" height="875" alt="image" src="https://github.com/user-attachments/assets/d260673e-2b5b-4363-8344-94866fa87cf3" />



Then config it:

| Setting | Configuration | Explanation |
| :--- | :--- | :--- |
| **Availability** | ⚪ Available from | Restricted access. |
| **Start time** | ``8:00 AM`` | Printer only works during business hours. |
| **End time** | ``6:30 PM`` | Printer stops working at 6:30 PM. |
| **Priority** | ``1`` | Standard priority (lower than the manager's priority of 99). |
| **Spool print documents** | 🔘 Spool print documents so program finishes printing faster | Spools the document before sending it to the printer. |
| **Spooling option** | 🔘 **Start printing after last page is spooled** | Forces the printer to wait until the entire job is received before printing. |
| **Direct printing** | ⚪ Print directly to the printer | **Leave Unchecked.** |


<img width="576" height="686" alt="image" src="https://github.com/user-attachments/assets/a222bb74-e78c-4fe3-9689-759e23133f41" />



Now we completed to config restricted.



---




## Part 5: Restrict weekend printing

### Create the Stop Printing scheduled task

Open **Server Manager** → **Tools** → **Task Scheduler**:

<img width="1917" height="880" alt="image" src="https://github.com/user-attachments/assets/9b98d588-2c63-4f33-86e1-8cd7d5a9a52a" />


Thhen select **Task Scheduler Library** -> **Create Task**:

<img width="1917" height="862" alt="image" src="https://github.com/user-attachments/assets/1e3e0e94-35f3-40d0-9830-c160ca74ae70" />


#### General tab

| Setting | Value |
| :--- | :--- |
| **Name** | ``Stop_Employee_Printing`` |
| **Description** | ``Restrict employee printing after working hours`` |
| **User account** | ``SYSTEM`` |
| **Run with highest privileges** | Checked |


<img width="782" height="596" alt="image" src="https://github.com/user-attachments/assets/2fb02690-bde0-45f5-9e3b-f1855c269217" />


<img width="567" height="312" alt="image" src="https://github.com/user-attachments/assets/acb163f3-63e5-4f53-8613-de17d6fd046d" />


<img width="787" height="600" alt="image" src="https://github.com/user-attachments/assets/f196bbff-b71c-4936-a477-c79c089cdf3a" />


<img width="782" height="597" alt="image" src="https://github.com/user-attachments/assets/f936805d-9003-4520-bb06-5e25e72fcde9" />


#### Triggers tab


<img width="787" height="597" alt="image" src="https://github.com/user-attachments/assets/391c56be-7303-4f29-95c2-2f01e2582594" />


| Field | Current Value (Incorrect) | Correct Value to Set |
| :--- | :--- | :--- |
| **Begin the task** | On a schedule | On a schedule |
| **Schedule Type** | 🔘 Weekly | 🔘 **Daily** |
| **Start time** | ``6:30:00 PM`` | ``6:30:00 PM`` |
| **Recur every** | 1 week on (Mon-Fri checked) | *(Disappears when Daily is selected)* |
| **Enabled** | Checked | Checked |


<img width="737" height="642" alt="image" src="https://github.com/user-attachments/assets/c4b4da01-7127-4d89-85e5-3dce627fb55a" />


<img width="775" height="595" alt="image" src="https://github.com/user-attachments/assets/4de92782-89c0-4c1d-9689-19c51b50762b" />


Now we completed to configure.



#### Actions tab

Click **New** → **Start a program**:

<img width="786" height="591" alt="image" src="https://github.com/user-attachments/assets/79f66128-5112-4e57-a584-28231e7ac389" />


Program/script:
````
C:\Windows\System32\cscript.exe
````

Then **Add arguments**:
````
//NoLogo "C:\Windows\System32\Printing_Admin_Scripts\en-US\prnqctl.vbs" -z -p "PRN_EMPLOYEES"
````

<img width="561" height="617" alt="image" src="https://github.com/user-attachments/assets/85231cfd-0cf4-4d78-b259-087d09fbddd2" />



---

#### Conditions tab

Configure:

| Section | Setting | Status |
| :--- | :--- | :--- |
| **Idle** | Start the task only if the computer is idle for | ⬜ Unchecked |
| **Power** | Start the task only if the computer is on AC power | ⬜ **Unchecked** (Change this) |
| **Power** | Stop if the computer switches to battery power | ⬜ **Unchecked** (Change this) |
| **Power** | Wake the computer to run this task | ⬜ Unchecked |
| **Network** | Start only if the following network connection is available | ⬜ Unchecked |


<img width="790" height="597" alt="image" src="https://github.com/user-attachments/assets/a760280a-ade3-41ee-b89b-d500361726e2" />




#### Settings tab

Configure:

Based on the specific settings shown in your image, here is the configuration formatted as a table:

| Setting | Status / Value |
| :--- | :--- |
| **Allow task to be run on demand** | ✅ Checked |
| **Run task as soon as possible after a scheduled start is missed** | ⬜ Unchecked |
| **If the task fails, restart every** | ✅ Checked |
| ↳ Restart every | `1 minute` |
| ↳ Attempt to restart up to | `3 times` |
| **Stop the task if it runs longer than** | ✅ Checked |
| ↳ Time limit | `5 minutes` |
| **If the running task does not end when requested, force it to stop** | ✅ Checked |
| **If the task is not scheduled to run again, delete it after** | ⬜ Unchecked |
| **If the task is already running, then the following rule applies** | `Do not start a new instance` |

<img width="787" height="602" alt="image" src="https://github.com/user-attachments/assets/1a4a923c-a4e1-47f3-bd5b-38a4d3ed04f0" />


In this after we completed to configure all just click on **Ok**.


----

### Create the Start Printing scheduled task

In this repeat the same process to create another task:


<img width="1917" height="846" alt="image" src="https://github.com/user-attachments/assets/ed4e76cd-0a71-4ce3-ac42-ff5591ec0aed" />


#### General Tab

| Setting | Value |
| :--- | :--- |
| **Name** | ``Start_Employee_Printing`` |
| **User account** | ``SYSTEM`` |
| **Run with highest privileges** | ``Checked`` |


<img width="790" height="597" alt="image" src="https://github.com/user-attachments/assets/f7884a87-57a9-436c-ae8e-46ac6462e6f3" />


<img width="565" height="317" alt="image" src="https://github.com/user-attachments/assets/ab8942c9-1a93-4881-b2b1-0828ffaf7f0c" />


<img width="782" height="602" alt="image" src="https://github.com/user-attachments/assets/63f99fb0-7f4c-471b-8985-d88e40bd54c3" />


#### Triggers 


<img width="791" height="597" alt="image" src="https://github.com/user-attachments/assets/00656a8b-7db7-488d-b4a2-359ba4a2094a" />


<img width="742" height="646" alt="image" src="https://github.com/user-attachments/assets/33319474-ed71-45fc-914b-e73bba4d4e39" />


<img width="737" height="642" alt="image" src="https://github.com/user-attachments/assets/334c5911-c56a-42aa-b563-42e6b98315d8" />






#### Actions Tab

<img width="790" height="600" alt="image" src="https://github.com/user-attachments/assets/241caa15-a66d-4415-b791-6b01bdc442d1" />



Program/script:
````
C:\Windows\System32\cscript.exe
````

Add arguments:
````
//NoLogo "C:\Windows\System32\Printing_Admin_Scripts\en-US\prnqctl.vbs" -m -p "PRN_EMPLOYEES"
````


<img width="561" height="617" alt="image" src="https://github.com/user-attachments/assets/8f1cad44-ce41-441c-a2cc-42f677769ddb" />



#### Conditions Tab

<img width="782" height="595" alt="image" src="https://github.com/user-attachments/assets/29cba54c-2dcc-47d4-bf59-7cca75308a98" />



#### Settings 


<img width="796" height="596" alt="image" src="https://github.com/user-attachments/assets/216a5c9e-37bb-4b43-bf8e-0af58c389893" />


Now we completed to configure.



----



## Part 6: Test from Windows 11 CLIENT01

### Test using manager account

So in this we will test with user that have level manager to test printer.

So in this I test with my user **v.marcelo**, also my user credentials is:

| Field | Value |
| :--- | :--- |
| **Username** | ``v.marcelo@netlab.com`` |
| **Password** | ``@M4rc310`` |

<img width="1917" height="945" alt="image" src="https://github.com/user-attachments/assets/5678a6f2-5a30-40a2-8547-d2cf1caac0b3" />


After login open **File Explorer**, then search:
````
\\DC01
````

<img width="1917" height="810" alt="image" src="https://github.com/user-attachments/assets/de2988fc-74d7-4dec-8b9f-830cb6e67350" />


<img width="1907" height="750" alt="image" src="https://github.com/user-attachments/assets/fbd659c2-dfa1-4ffd-ac23-9d0c349c607f" />


Now we see 2 share printer.


Then click on **PRN_MNAGERS**, then enter admin credentials:

<img width="465" height="552" alt="image" src="https://github.com/user-attachments/assets/8131c59b-2fd8-450e-a6b9-1a50201ae8a0" />


<img width="1912" height="891" alt="image" src="https://github.com/user-attachments/assets/5970dc4f-9b19-46e2-b3d1-0066946ab3e2" />


<img width="697" height="446" alt="image" src="https://github.com/user-attachments/assets/7c942208-7476-4741-b96e-ae63a2b75471" />


Now it start show.


Then test print, in this open **Notepad** by just press `Ctrl + S` enter:
````
notepad
````
Then enter.

After open **Notepad** enter:
````
NetLab Company
IT Department
User: Vieira Marcelo
Position: IT Manager
Printer Permission Test
````

<img width="1430" height="642" alt="image" src="https://github.com/user-attachments/assets/ebe2a8c1-f0f8-483b-b02c-563e084d3918" />


Press ``Ctrl + P``, select **PRN_MANAGERS**, and click **Print**:

<img width="847" height="737" alt="image" src="https://github.com/user-attachments/assets/4101114d-f0ba-406a-8144-5ff745c3bff6" />


Then it will silent, cause it started printing on machine print.


Now we got successful to test with **Manager** printer.



-----



### Test with normal employees

In this login to our normal employee for test.


So in this I test with my user `c.ronaldo`, in this my credentials is:

| Field | Value |
| :--- | :--- |
| **Username** | ``c.ronaldo@netlab.com`` |
| **Password** | ``@R0n41d0`` |

<img width="1910" height="922" alt="image" src="https://github.com/user-attachments/assets/00bbd8d7-dd44-49d9-a3c6-24c8bfba791a" />


Then after start login, open **File Explorer**, then enter:
````
\\DC01
````

<img width="1662" height="652" alt="image" src="https://github.com/user-attachments/assets/b7943ada-a14e-4426-bd9e-bf6e9ab95bcb" />


<img width="1916" height="855" alt="image" src="https://github.com/user-attachments/assets/5b0bf747-0ffa-48fb-b254-38ae0b3e8aeb" />


Now we seee 2 printer.


Then test print, in this open **Notepad** by just press `Ctrl + S` enter:
````
notepad
````
Then enter.

After notepad open then in this we can test anything:

<img width="1428" height="632" alt="image" src="https://github.com/user-attachments/assets/600dc773-e689-4084-b347-3dcfb28cb8d7" />


Press ``Ctrl + P`` click **Print**:

<img width="1438" height="670" alt="image" src="https://github.com/user-attachments/assets/7576d6ad-9b41-4511-a20b-9a2a577547b4" />


Now in this we can print, cause it just time only `09:03 AM`:

<img width="1917" height="947" alt="image" src="https://github.com/user-attachments/assets/6bb880fc-1f65-46e1-97a1-c0c0657d1543" />



Then click save it will start printing.



----











































