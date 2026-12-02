<h1 align="center"> Printer Restrict Permission.md </h1>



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
| | Cristiano Ronaldo | GOAT of Football | Restricted |
| | Gareth Bale | IT Support | *(Not specified)* |




<img width="1024" height="550" alt="download" src="https://github.com/user-attachments/assets/cc45057e-3b18-4624-a45f-05bd0745ca16" />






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



## Part 2: Install and configure Print Server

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

``Right-click`` on **Printers** → **Add Printer**:

<img width="1917" height="887" alt="image" src="https://github.com/user-attachments/assets/ef168c37-9b6f-45e0-8eda-30e818da6dce" />



<img width="720" height="577" alt="image" src="https://github.com/user-attachments/assets/c2f17831-bc76-400c-adbf-a9201387d079" />


<img width="721" height="577" alt="image" src="https://github.com/user-attachments/assets/06410b9a-3a80-4394-8f9f-f25cb3db2434" />


<img width="721" height="577" alt="image" src="https://github.com/user-attachments/assets/b5f421b9-7a2e-49f2-8a1a-f06e492a2a07" />


Then config:

| Field | Value |
| :--- | :--- |
| **Printer Name** | ``PRN_COMPANY`` |
| **Share this printer** | Checked ✅ |
| **Share Name** | ``PRN_COMPANY`` |
| **Location** | ``NetLab Company`` |
| **Comment** | ``Company Time-Based Printing Policy`` |

<img width="720" height="581" alt="image" src="https://github.com/user-attachments/assets/fdf933f2-f57a-40ac-99aa-4ab82268e63e" />


<img width="717" height="580" alt="image" src="https://github.com/user-attachments/assets/1f3b5559-526b-4a4b-ae9c-5a94552b7669" />


<img width="722" height="577" alt="image" src="https://github.com/user-attachments/assets/b9362609-bbc8-4f29-a58f-f84529484ba2" />


<img width="1915" height="877" alt="image" src="https://github.com/user-attachments/assets/e089a39a-1fa7-4174-8cd5-54143164fc25" />


Now we got successful to add new printer.



---


### Configure printer availability


``Right-click`` **PRN_COMPANY** → **Properties** → **Advanced**


| Setting | Configuration |
| :--- | :--- |
| **Availability** | 🔘 Always available |
| **Priority** | `1` |
| **Spool print documents** | 🔘 Spool print documents so program finishes printing faster |
| **Spooling option** | 🔘 Start printing immediately |
| **Direct printing** | ⚪ Print directly to the printer (Unchecked) |

<img width="1906" height="877" alt="image" src="https://github.com/user-attachments/assets/08501de7-a7de-4337-a425-adbae17003da" />


<img width="577" height="702" alt="image" src="https://github.com/user-attachments/assets/7d9439dd-055d-4327-a31a-ac859ee06e44" />



---



## Part 3: Configure printer security permissions


### Configure allowed printing permissions

``Right-click`` **PRN_COMPANY** → **Properties** → **Security**:

<img width="1917" height="797" alt="image" src="https://github.com/user-attachments/assets/11d96a54-9b4f-45c7-ac09-1f1639a3a2b0" />


<img width="575" height="687" alt="image" src="https://github.com/user-attachments/assets/f6ac48a7-fdd7-4746-9cc5-6022f1f14978" />


<img width="567" height="682" alt="image" src="https://github.com/user-attachments/assets/7f4317d7-cf15-446e-a704-aa5991a14979" />


Then add:
````
DL_Print_Managers; DL_Print_Employees
````

<img width="570" height="307" alt="image" src="https://github.com/user-attachments/assets/a7617f3a-6a62-4b45-be70-9af136a40a70" />


Select ``DL_Print_Managers`` and allow only **Print**. Select ``DL_Print_Employees`` and also allow only **Print**:

<img width="576" height="692" alt="image" src="https://github.com/user-attachments/assets/de4ad1ae-8d23-49c6-a840-7490270acf21" />


<img width="571" height="697" alt="image" src="https://github.com/user-attachments/assets/d8c26e34-b849-4d7f-adef-2ade59ce7258" />


---




## Part 4: Create two printer permission configurations

In this we will save two security configurations for the same printer.


### Create a security folder

On **Windows Server**, open **File Explorer**, then go to:
````
C:\
````
And create a folder named:
````
PrinterSecurity
````

<img width="1916" height="872" alt="image" src="https://github.com/user-attachments/assets/84fecd9a-299b-4d21-a65c-8b89999d19d1" />


<img width="1137" height="802" alt="image" src="https://github.com/user-attachments/assets/f48938a9-68dc-4cd1-a21a-d63c30b8936d" />


Now we was created.


Then ``Right-click`` on **PrinterSecurity** → **Properties** → **Security** → **Advanced**:

<img width="1366" height="822" alt="image" src="https://github.com/user-attachments/assets/78261c76-e49d-4057-8e26-a952ffadb0a8" />


<img width="485" height="587" alt="image" src="https://github.com/user-attachments/assets/0f59fa5f-2db2-4c29-b98c-f126d5b4ed89" />


<img width="1017" height="635" alt="image" src="https://github.com/user-attachments/assets/da0e7869-b147-4f31-808a-fbbecb4c05d4" />


<img width="642" height="372" alt="image" src="https://github.com/user-attachments/assets/cd5b23f9-50cd-41c7-ba2a-c17f789b1f0a" />


<img width="1020" height="637" alt="image" src="https://github.com/user-attachments/assets/9565c9b1-cef4-4eda-bc26-45547dbebeea" />


Now we see this just click on **Apply** -> **OK**.

<img width="487" height="590" alt="image" src="https://github.com/user-attachments/assets/791b638b-bc5f-4482-810a-96e3d1308d5a" />






## Part 5: Create automatic printing restriction script


#### Create the script using Notepad**

Instead of creating independent Allow and Deny tasks, we will create a single script that checks:
- Is today Monday through Friday?
- Is the current time at least 8:00 AM?
- Is the current time before 6:30 PM?

If all three conditions are true, employees are allowed. Otherwise, employees are restricted.

Managers are allowed in both configurations:

````mermaid
flowchart TD
    A[Start Scheduled Task] --> B{Monday to Friday?}
    B -->|Yes| C{08:00 to before 18:30?}
    B -->|No| E[Restrict Employees]
    C -->|Yes| D[Allow Employees]
    C -->|No| E
    D --> F[Managers and Employees Allowed]
    E --> G[Only Managers Allowed]
    class D,F success
    class E,G warning
````

In this first open **Notepad** as **Administrator**, then past:
````vbs
Option Explicit

Const BASE = "C:\PrinterSecurity\"
Const PRINTER_NAME = "PRN_COMPANY"

Dim svc, helper, fso
Dim printers, item, printer
Dim mode, currentTime, dayNumber, minutes
Dim configFile, target, currentAcl
Dim file, desired, rc

Set fso = CreateObject("Scripting.FileSystemObject")

Set svc = GetObject( _
    "winmgmts:{impersonationLevel=impersonate}!\\.\root\cimv2")

Set helper = svc.Get("Win32_SecurityDescriptorHelper")

Set printers = svc.ExecQuery( _
    "SELECT * FROM Win32_Printer WHERE Name = '" & _
    PRINTER_NAME & "'")

Set printer = Nothing

For Each item In printers
    Set printer = item
    Exit For
Next

If printer Is Nothing Then
    Fail "Printer not found: " & PRINTER_NAME
End If

mode = "auto"

If WScript.Arguments.Count > 0 Then
    mode = LCase(WScript.Arguments(0))
End If

Select Case mode

    Case "save-allow"

        configFile = BASE & "Allow_Employees.sddl"
        SavePolicy configFile
        WScript.Quit 0

    Case "save-restrict"

        configFile = BASE & "Restrict_Employees.sddl"
        SavePolicy configFile
        WScript.Quit 0

    Case "test-allow"

        configFile = BASE & "Allow_Employees.sddl"

    Case "test-restrict"

        configFile = BASE & "Restrict_Employees.sddl"

    Case "auto"

        currentTime = Now
        dayNumber = Weekday(currentTime, vbMonday)

        minutes = Hour(currentTime) * 60 + Minute(currentTime)

        If dayNumber <= 5 And minutes >= 480 _
            And minutes < 1110 Then

            configFile = BASE & "Allow_Employees.sddl"

        Else

            configFile = BASE & "Restrict_Employees.sddl"

        End If

    Case Else

        Fail "Invalid command argument."

End Select

WScript.Echo "=================================="
WScript.Echo " NETLAB COMPANY PRINTING POLICY"
WScript.Echo "=================================="
WScript.Echo "Printer: " & PRINTER_NAME
WScript.Echo "Time: " & Now
WScript.Echo "Mode: " & mode
WScript.Echo "Policy: " & configFile

If Not fso.FileExists(configFile) Then
    Fail "Configuration file not found."
End If

Set file = fso.OpenTextFile(configFile, 1)
target = Trim(file.ReadAll)
file.Close

If Left(target, 2) <> "D:" Or InStr(target, "(") = 0 Then
    Fail "Invalid permission configuration."
End If

currentAcl = GetDacl()

If currentAcl = target Then

    WScript.Echo "[OK] Correct permissions already applied."
    WScript.Quit 0

End If

rc = helper.SDDLToWin32SD(target, desired)

If rc <> 0 Then
    Fail "Permission conversion failed. Code: " & rc
End If

rc = printer.SetSecurityDescriptor(desired)

If rc <> 0 Then
    Fail "Permission update failed. Code: " & rc
End If

If GetDacl() <> target Then
    Fail "Read-back differs. Verify printer Security tab."
End If

WScript.Echo "[OK] Printer permissions updated."
WScript.Echo "=================================="

WScript.Quit 0


Function GetDacl()

    Dim sd, result, sddl
    Dim startPos, endPos

    result = printer.GetSecurityDescriptor(sd)

    If result <> 0 Then
        Fail "Cannot read printer permissions. Code: " & result
    End If

    result = helper.Win32SDToSDDL(sd, sddl)

    If result <> 0 Then
        Fail "Cannot convert printer permissions. Code: " & result
    End If

    startPos = InStr(1, sddl, "D:", vbBinaryCompare)

    If startPos = 0 Then
        Fail "Printer DACL not found."
    End If

    sddl = Mid(sddl, startPos)

    endPos = InStr(1, sddl, "S:", vbBinaryCompare)

    If endPos > 0 Then
        sddl = Left(sddl, endPos - 1)
    End If

    If InStr(sddl, "(") = 0 Then
        Fail "Empty or unsupported printer DACL."
    End If

    GetDacl = sddl

End Function


Sub SavePolicy(path)

    Dim outputFile

    Set outputFile = fso.CreateTextFile(path, True)
    outputFile.Write GetDacl()
    outputFile.Close

    WScript.Echo "[OK] Saved policy: " & path

End Sub


Sub Fail(message)

    WScript.Echo "[ERROR] " & message
    WScript.Quit 1

End Sub
````

<img width="1211" height="856" alt="image" src="https://github.com/user-attachments/assets/19f7c9ee-bf83-4422-9a94-2ca451718e6a" />


<img width="900" height="852" alt="image" src="https://github.com/user-attachments/assets/9cf4ce39-a432-4851-b90e-f04d1d1f3412" />



Then save it in:
````
C:\PrinterSecurity
````

Then name it:
````
Auto_Printer_Policy.vbs
````

<img width="1082" height="637" alt="image" src="https://github.com/user-attachments/assets/139c3b58-9785-4e6b-bc6c-5ffe72f374ae" />




Then open **File Explorer**, then go to:
````
C:\PrinterSecurity
````

<img width="1311" height="810" alt="image" src="https://github.com/user-attachments/assets/2ed117c5-ef25-456d-a684-c265618b04ad" />



Now we see our script.


----


## Part 6: Save the two permission policies


### Save the allowed policy

````
Print Management
└── PRN_COMPANY
    └── Properties
        └── Security
````

<img width="1917" height="740" alt="image" src="https://github.com/user-attachments/assets/a36ce559-45d2-46e1-8aa0-f16e310566c2" />



<img width="582" height="692" alt="image" src="https://github.com/user-attachments/assets/25f36ff7-6bf2-457f-8491-6c174efd853e" />


Now we see this user, then just click **Ok**.

Then open **CMD** as **Administrator** and run:
````cmd
cscript.exe //NoLogo "C:\PrinterSecurity\Auto_Printer_Policy.vbs" save-allow
````

<img width="1292" height="277" alt="image" src="https://github.com/user-attachments/assets/2b5dab90-82b5-4130-bdfe-d4f0d8830ba1" />


Now we got successful.


---


### Save the restricted policy

`Right-Click` **PRN_COMPANY** → **Properties** → **Security**, Select **DL_Print_Employees** → **Remove**:

<img width="1917" height="722" alt="image" src="https://github.com/user-attachments/assets/753c39a9-5e9c-4b64-ac8c-bf09361ff09a" />


<img width="572" height="692" alt="image" src="https://github.com/user-attachments/assets/dcea50ec-d319-495f-8412-4f3e95640011" />


<img width="582" height="690" alt="image" src="https://github.com/user-attachments/assets/76742850-9d9f-45c1-a6aa-8f2765241166" />


Then execute it on **CMD**:
````cmd
cscript.exe //NoLogo "C:\PrinterSecurity\Auto_Printer_Policy.vbs" save-restrict
````
<img width="1293" height="160" alt="image" src="https://github.com/user-attachments/assets/d5cd23f8-a532-4741-ad1f-a5f0955f9831" />



Thren verify it:
````
dir C:\PrinterSecurity
````
<img width="817" height="315" alt="image" src="https://github.com/user-attachments/assets/8137078d-bced-45ff-9e71-8912b2a030a7" />


Now we see our file.



### Test the new method before automating it

Testallowing employees:

````cmd
cscript.exe //NoLogo "C:\PrinterSecurity\Auto_Printer_Policy.vbs" test-allow
````

<img width="1260" height="250" alt="image" src="https://github.com/user-attachments/assets/1057f88a-5321-4519-b8ac-631f932bf902" />



Then test automatic mode:
````cmd
cscript.exe //NoLogo "C:\PrinterSecurity\Auto_Printer_Policy.vbs" auto
````

<img width="1197" height="250" alt="image" src="https://github.com/user-attachments/assets/a46185db-37a7-4a2f-ac95-9bd5217b9ec8" />



Now we completed all.



---






## Part 7: Configure Task Scheduler

### Create a scheduled task

On **Server Manager** → **Tools** → **Task Scheduler**:

<img width="1920" height="862" alt="image" src="https://github.com/user-attachments/assets/ef8b3a80-96d4-4de1-b13a-5e8f1cc9e9c8" />


**Task Scheduler Library** → **Create Task**:

<img width="1917" height="646" alt="image" src="https://github.com/user-attachments/assets/4a15722c-ebc7-4335-b60c-cfca9e47b935" />





#### General tab

Then config:

| Field | Value |
| :--- | :--- |
| **Name** | ``Company_Printer_Time_Policy`` |
| **Description** | ``Allow managers to print 24/7 and restrict employees to Monday–Friday, 8:00 AM–6:30 PM.`` |
| **User account** | ``NT AUTHORITY\SYSTEM`` |
| **Run with highest privileges** | Checked ✅ |
| **Hidden** | Unchecked ⬜ |

<img width="782" height="597" alt="image" src="https://github.com/user-attachments/assets/773a4aff-e83e-4a92-9c61-dd7506a0a2a1" />


<img width="570" height="312" alt="image" src="https://github.com/user-attachments/assets/ac102d12-6594-4f13-852e-eff775c4e7e4" />


<img width="781" height="602" alt="image" src="https://github.com/user-attachments/assets/881e622f-4e3e-4ee2-bce6-e6c098658e88" />


Now we completed to configured.




#### Triggers Tab

<img width="785" height="606" alt="image" src="https://github.com/user-attachments/assets/0a7f298b-568c-42da-a821-ccf660a1a1ff" />


##### Trigger 1: Every day at 8:00 AM

| Step | Action | Value / Selection |
| :--- | :--- | :--- |
| 1 | Click **New...** | (On the Triggers tab) |
| 2 | Begin the task | `On a schedule` |
| 3 | Settings | 🔘 **Daily** |
| 4 | Start | `8:00:00 AM` |
| 5 | Recur every | `1` days |
| 6 | Click **OK** | (Save) |

<img width="727" height="635" alt="image" src="https://github.com/user-attachments/assets/f5575346-2f79-4c4d-86e8-f0e34ff391b1" />


##### Trigger 2: Every day at 6:30 PM

| Step | Action | Value / Selection |
| :--- | :--- | :--- |
| 1 | Click **New...** | (On the Triggers tab) |
| 2 | Begin the task | `On a schedule` |
| 3 | Settings | 🔘 **Daily** |
| 4 | Start | `6:30:00 PM` |
| 5 | Recur every | `1` days |
| 6 | Click **OK** | (Save) |

<img width="780" height="592" alt="image" src="https://github.com/user-attachments/assets/7ff42498-43b2-4ae0-bc57-9bd34413e227" />


<img width="731" height="641" alt="image" src="https://github.com/user-attachments/assets/f6c1037e-e23a-4d14-ae1c-705e82cf4b38" />



##### Trigger 3: At system startup

| Step | Action | Value / Selection |
| :--- | :--- | :--- |
| 1 | Click **New...** | (On the Triggers tab) |
| 2 | Begin the task | Dropdown: **`At startup`** |
| 3 | Leave the rest | (Default settings) |
| 4 | Click **OK** | (Save) |

<img width="787" height="597" alt="image" src="https://github.com/user-attachments/assets/48be0add-57e3-4fa2-9c7e-fd5328812015" />

<img width="736" height="637" alt="image" src="https://github.com/user-attachments/assets/8e4c0a41-44c4-4cf6-aeda-60f418f4db1a" />



<img width="792" height="600" alt="image" src="https://github.com/user-attachments/assets/45bc7cc9-aa72-4970-9e71-f929ab4bc2b6" />




##### Trigger 4: Automatic recovery

<img width="785" height="602" alt="image" src="https://github.com/user-attachments/assets/642625db-07db-4c1c-8eb3-f40dc5de1602" />


<img width="742" height="637" alt="image" src="https://github.com/user-attachments/assets/b5b769da-f0b2-40fa-a9b8-2270a9a87ac0" />


<img width="786" height="587" alt="image" src="https://github.com/user-attachments/assets/3aa23db5-2994-4382-b018-82c17caa500a" />


Now we have configured 4 Trigger.

---


#### Configure Actions

Select **Actions** → **New**:

<img width="785" height="595" alt="image" src="https://github.com/user-attachments/assets/7e0b4247-f70b-445e-b0d1-6287a1fc6ce6" />


Then configure:

| Field | Value |
| :--- | :--- |
| **Action** | Start a program |
| **Program/script** | `C:\Windows\System32\cscript.exe` |
| **Add arguments (optional)** | `//NoLogo "C:\PrinterSecurity\Auto_Printer_Policy.vbs" auto` |
| **Start in (optional)** | `C:\PrinterSecurity` |


<img width="566" height="617" alt="image" src="https://github.com/user-attachments/assets/f8cfaa44-d14d-4205-9314-450d7c9b9991" />


Now we got to config the action.


---



#### Configure Conditions

Leave all these options unchecked:

| Section | Setting | Status |
| :--- | :--- | :--- |
| **Idle** | Start the task only if the computer is idle for | ⬜ Unchecked |
| **Power** | Start the task only if the computer is on AC power | ⬜ Unchecked |
| **Power** | Stop if the computer switches to battery power | ⬜ Unchecked |
| **Power** | Wake the computer to run this task | ⬜ Unchecked |
| **Network** | Start only if the following network connection is available | ⬜ Unchecked |

<img width="785" height="597" alt="image" src="https://github.com/user-attachments/assets/c8eb81aa-c0d9-477e-8b41-af02d08929cc" />


---


#### Configure Settings

| Setting | Status / Value |
| :--- | :--- |
| **Allow task to be run on demand** | ✅ Checked |
| **Run task as soon as possible after a scheduled start is missed** | ✅ Checked |
| **If the task fails, restart every** | ✅ Checked |
| ↳ Restart every | `1 minute` |
| ↳ Attempt to restart up to | `3 times` |
| **Stop the task if it runs longer than** | ✅ Checked |
| ↳ Time limit | `5 minutes` |
| **If the running task does not end when requested, force it to stop** | ✅ Checked |
| **Delete task if not scheduled to run again** | ⬜ Unchecked |
| **If the task is already running** | `Do not start a new instance` |

<img width="785" height="597" alt="image" src="https://github.com/user-attachments/assets/22109757-6607-4538-886a-bc2dd27cebc3" />


Now we completed to config all tab.


---


### Run the task

In **Task Scheduler Library**, then `Right-Click` -> then click **Run**:


<img width="1917" height="857" alt="image" src="https://github.com/user-attachments/assets/e1de2b79-cbfd-4a8e-9c01-ff3a335d9ee4" />


----


## Part 7: Configure Windows 11 client


### Connect the same printer to both users

On **Windows 11**, in this I want to configure on normal employees to test.


Then in this sign in as ``Cristiano Ronaldo`` during the allowed configuration.

In this I login to my user `c.ronaldo`, also my credential this user is:

| Field | Value |
| :--- | :--- |
| **Username** | ``c.ronaldo@netlab.com`` |
| **Password** | ``@R0n41d0`` |


<img width="1917" height="932" alt="image" src="https://github.com/user-attachments/assets/6f9c6e5a-60ea-4ed0-ae0b-1b543f10d336" />


After login then oopen **File Explorer**, then search:
````
\\DC01
````

<img width="1917" height="701" alt="image" src="https://github.com/user-attachments/assets/e1d000d5-e117-4e39-b71e-a16e4bde6ff6" />

Now we see **Printer**.




Then ``Right-click`` **PRN_COMPANY** → **Connect**:

<img width="1917" height="755" alt="image" src="https://github.com/user-attachments/assets/d7d3a836-f289-4aa4-96b6-a1caecca7980" />


Then in this we can connect to our machine print, cause on **Windows Server** have time:
````
9 AM
````
<img width="1917" height="942" alt="image" src="https://github.com/user-attachments/assets/ed67649d-ff56-43cb-9322-95a351b5f947" />


Then test to make outside time, so in this I change time on **Windows Server**, open **Server Manager**:


<img width="1918" height="887" alt="image" src="https://github.com/user-attachments/assets/c87f5850-ce61-4309-9335-052a6b291a4b" />


<img width="515" height="612" alt="image" src="https://github.com/user-attachments/assets/1e1c57bc-9c4d-4b1f-b924-50d40749164f" />




Then test to print, just open **Notepad** enter:

````
NetLab Company
IT Department
User: Ronaldo GOAT of Football
Position: Stuff
Printer Permission Test
````
<img width="1191" height="635" alt="image" src="https://github.com/user-attachments/assets/606961c1-845a-4f6d-8b96-edf02dbda225" />


Press ``Ctrl + P``, select **PRN_MANAGERS**:

<img width="1612" height="852" alt="image" src="https://github.com/user-attachments/assets/c847f783-89c4-44ec-9e5f-8df54b2a0929" />


Now we got successful in this.


Then in this I change it to:
````
9 PM
````
<img width="452" height="517" alt="image" src="https://github.com/user-attachments/assets/982655f9-f3db-4999-8021-65d20cfa8b42" />


<img width="517" height="626" alt="image" src="https://github.com/user-attachments/assets/0f917a26-39e1-445c-ae42-add28be1402c" />


Then run:
````cmd
cscript.exe //NoLogo "C:\PrinterSecurity\Auto_Printer_Policy.vbs" auto
````


<img width="1212" height="307" alt="image" src="https://github.com/user-attachments/assets/7094350c-d3ed-40e9-945c-c55ec0e476e0" />



This command to automatically apply printer permissions based on the current day and time of our Windows Server.



Then back to our **Windows 11**, open **File Explorer** again and go to:
````
\\DC01
````

<img width="1917" height="813" alt="image" src="https://github.com/user-attachments/assets/9bacf3bc-359a-4614-a1d0-efa5dded5f8c" />


Now we got restricted.


Then test to print, just open **Notepad** enter:

````
NetLab Company
IT Department
User: Ronaldo GOAT of Football
Position: Stuff
Printer Permission Test
````
<img width="1191" height="635" alt="image" src="https://github.com/user-attachments/assets/606961c1-845a-4f6d-8b96-edf02dbda225" />


Press ``Ctrl + P``, select **PRN_MANAGERS**:

<img width="840" height="735" alt="image" src="https://github.com/user-attachments/assets/aca9a457-1722-42dd-b65d-68cbcb8943ae" />


Now it will show this.

So in this we get successful.




----


### Test with manager:

In this I login to my user **Marcelo**, with credentials:

| Field | Value |
| :--- | :--- |
| **Username** | ``v.marcelo@netlab.com`` |
| **Password** | ``@M4rc310`` |

<img width="1917" height="945" alt="image" src="https://github.com/user-attachments/assets/5678a6f2-5a30-40a2-8547-d2cf1caac0b3" />


After login open **File Explorer**, then search:
````
\\DC01
````
<img width="1747" height="672" alt="image" src="https://github.com/user-attachments/assets/f4d7529d-b337-4f7a-a9d3-1ec2d8f3da0f" />




But first in this I check my **Windows Server** current time:


<img width="1919" height="935" alt="image" src="https://github.com/user-attachments/assets/a4edeccb-66e9-4adc-aaaa-5eae9ab5d50d" />


Now my **Windows Server** current time is `9 PM`.

Then back to our **Windows 11**, then test to double click on **PRN_COMPANY**:

<img width="1917" height="757" alt="image" src="https://github.com/user-attachments/assets/9f0a11d3-710f-4a06-b781-3c8cba0c08e2" />


Now we got successful.



Then test to print, just open **Notepad** enter:
````
NetLab Company
IT Department
User: Vieira Marcelo
Position: IT Manager
Printer Permission Test
````


<img width="1422" height="642" alt="image" src="https://github.com/user-attachments/assets/08caf420-876c-455a-9e00-eedbd99966ad" />



Press ``Ctrl + P``, select **PRN_MANAGERS**, and click **Print**:

<img width="842" height="736" alt="image" src="https://github.com/user-attachments/assets/63a8a1d6-6a83-4456-9311-bf2d20ddb7fc" />


<img width="1917" height="881" alt="image" src="https://github.com/user-attachments/assets/e2c884da-1840-4bd1-8b31-6d6d4063ed43" />


Then after we click on **Print** it will not apear anything, cause it start printing in machine.


So now we got successful.


------

