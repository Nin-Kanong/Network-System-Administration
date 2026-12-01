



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














