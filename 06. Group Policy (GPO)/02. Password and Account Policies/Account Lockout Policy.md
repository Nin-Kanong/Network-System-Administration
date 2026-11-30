<h1 align="center"> Account Lockout Policy </h1>



---


## Create the HR Account Lockout Policy

### Open Active Directory Administrative Center


Server Manager → Tools → Active Directory Administrative Center:


<img width="1917" height="876" alt="image" src="https://github.com/user-attachments/assets/e742f8b5-f45f-4151-a6fc-cde1c1da1588" />


In this navigate to:
````
netlab (local)
 └── System
      └── Password Settings Container
````

<img width="1917" height="747" alt="image" src="https://github.com/user-attachments/assets/057dc8cc-eed8-46e2-84b5-a42c364d0216" />



#### Configure all password policy settings


Based on the screenshots, you are setting up a **Fine-Grained Password Policy (PSO - Password Settings Object)** in Active Directory. 

Here is the exact information you need to enter into your Active Directory Administrative Center (or Windows Server GUI) to match these images:

##### 1. Create Password Settings
| Field | Value to Enter |
| :--- | :--- |
| **Name** | `HR-Account-Lockout-Policy` |
| **Precedence** | `1` |
| *(Optional)* Description | (Leave blank or add your own note) |

---

##### 2. Password Settings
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

##### 3. Account Lockout Settings
Check the box and enter these exact values:

| Setting | Checkbox / Selection | Value |
| :--- | :--- | :--- |
| **Enforce account lockout policy** | ✅ Checked | (Leave blank) |
| **Number of failed logon attempts allowed** | (Type this in) | `2` |
| **Reset failed logon attempts count after (mins)** | (Type this in) | `1` |
| **Account will be locked out** | 🔘 Select the **Bottom** Radio Button | `For a duration of (mins): 1` |
| **Protect from accidental deletion** | ✅ Checked | (Leave blank) |


<img width="1917" height="882" alt="image" src="https://github.com/user-attachments/assets/a6dfeb60-5cf9-4417-9ee4-7fbccf4cf61a" />





---

##### 4. Directly Applies To
This is the most important step. You need to attach this policy to the HR group.
1. Click the **Add** button.
2. Type `GG_HR` (or search for the Global Group `GG_HR`).
3. Click **OK** to add it to the list.


<img width="1917" height="876" alt="image" src="https://github.com/user-attachments/assets/6f75b191-5cf6-4d12-a3e0-1c048f20afc2" />


<img width="602" height="307" alt="image" src="https://github.com/user-attachments/assets/d45b32ff-7773-4b9c-94bc-2aeb3d113bdc" />


<img width="1917" height="877" alt="image" src="https://github.com/user-attachments/assets/5578f21d-e944-465e-b6c1-003f44bf75c4" />



Then `Double-Click` on **Password Settings Containers**:

<img width="1917" height="781" alt="image" src="https://github.com/user-attachments/assets/1484ffc6-64b7-4513-a01e-2fac3761e66f" />































































