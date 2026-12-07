<h1 align="center"> Account Lockout Policy </h1>



---


## Create the HR Account Lockout Policy

### Open Active Directory Administrative Center


**Server Manager** → **Tools** → **Active Directory Administrative Center**:


<img width="1917" height="876" alt="image" src="https://github.com/user-attachments/assets/e742f8b5-f45f-4151-a6fc-cde1c1da1588" />


In this navigate to:
````
netlab (local)
 └── System
      └── Password Settings Container
````

<img width="1917" height="747" alt="image" src="https://github.com/user-attachments/assets/057dc8cc-eed8-46e2-84b5-a42c364d0216" />



### Configure all password policy settings


Based on the screenshots, we are setting up a **Fine-Grained Password Policy (PSO - Password Settings Object)** in Active Directory. 

Here is the exact information we need to enter into your Active Directory Administrative Center (or Windows Server GUI) to match these images:

#### 1. Create Password Settings
| Field | Value to Enter |
| :--- | :--- |
| **Name** | `HR-Account-Lockout-Policy` |
| **Precedence** | `1` |
| *(Optional)* Description | (Leave blank or add your own note) |

---

#### 2. Password Settings
Check the boxes and enter these exact values:

| Setting | Checkbox | Value |
| :--- | :--- | :--- |
| **Enforce minimum password length** | ✅ Checked | `8` |
| **Enforce password history** | ✅ Checked | `24` |
| **Password must be stored using reversible encryption** | ⬜ **Unchecked** | (Leave blank) |
| **Password must meet complexity requirements** | ✅ Checked | (Leave blank) |
| **Enforce minimum password age** | ✅ Checked | `1 day` |
| **Enforce maximum password age** | ✅ Checked | `42 days` |

---

#### 3. Account Lockout Settings
Check the box and enter these exact values:

| Setting | Checkbox / Selection | Value |
| :--- | :--- | :--- |
| **Enforce account lockout policy** | ✅ Checked | (Leave blank) |
| **Number of failed logon attempts allowed** | (Type this in) | `1` |
| **Reset failed logon attempts count after (mins)** | (Type this in) | `1` |
| **Account will be locked out** | 🔘 Select the **Bottom** Radio Button | `For a duration of (mins): 1` |
| **Protect from accidental deletion** | ✅ Checked | (Leave blank) |


<img width="1917" height="882" alt="image" src="https://github.com/user-attachments/assets/a6dfeb60-5cf9-4417-9ee4-7fbccf4cf61a" />





---

#### 4. Directly Applies To
This is the most important step. You need to attach this policy to the HR group.
1. Click the **Add** button.
2. Type `GG_HR` (or search for the Global Group `GG_HR`).
3. Click **OK** to add it to the list.


<img width="1917" height="876" alt="image" src="https://github.com/user-attachments/assets/6f75b191-5cf6-4d12-a3e0-1c048f20afc2" />


<img width="602" height="307" alt="image" src="https://github.com/user-attachments/assets/d45b32ff-7773-4b9c-94bc-2aeb3d113bdc" />


<img width="1917" height="877" alt="image" src="https://github.com/user-attachments/assets/5578f21d-e944-465e-b6c1-003f44bf75c4" />



Then `Double-Click` on **Password Settings Containers**:

<img width="1917" height="781" alt="image" src="https://github.com/user-attachments/assets/1484ffc6-64b7-4513-a01e-2fac3761e66f" />


<img width="1912" height="860" alt="image" src="https://github.com/user-attachments/assets/7a0c13fe-ce2e-4b29-9928-9f3af714124e" />


Now we see our new policy.

----



## Test with HR Department

### Test 3 failed logins on with User HR department

So in this I login with user in my **HR** department as `pe.pe`.


**Test first failed Attempt:**

<img width="1916" height="925" alt="image" src="https://github.com/user-attachments/assets/48bac68c-1ac3-459c-82d9-51af1b50303c" />


<img width="1581" height="730" alt="image" src="https://github.com/user-attachments/assets/37c8ef41-8135-4655-806b-380281028159" />



**Test second failed Attempt:**

<img width="1357" height="686" alt="image" src="https://github.com/user-attachments/assets/5bda0097-2330-4e30-b52e-5d07c0bac713" />


<img width="1215" height="728" alt="image" src="https://github.com/user-attachments/assets/c80cce8f-d3b7-4859-88cb-faf7e041c2c6" />


**Test third failed Attempt:**

<img width="1910" height="926" alt="image" src="https://github.com/user-attachments/assets/c8190597-7fc3-4096-9e45-27351cff4355" />



<img width="1278" height="743" alt="image" src="https://github.com/user-attachments/assets/eb3cabb4-0b74-47e4-9e17-83bb0628b6cd" />


Now it show this after we failed.


Then wait it 1 minute, then it will normal can login to it.



Then test login with correct password:

<img width="1902" height="930" alt="image" src="https://github.com/user-attachments/assets/7055b995-32ba-49bd-9aae-064fbbbc61b5" />



<img width="1802" height="862" alt="image" src="https://github.com/user-attachments/assets/718eebb8-680a-464c-a1a8-e09fe002a88e" />


<img width="1917" height="955" alt="image" src="https://github.com/user-attachments/assets/6eb73503-53a6-49bd-9b41-847ec6e55d62" />





Now we got successful.



------
