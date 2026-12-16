<h1 align="center"> Prepare the Backup Environment </h1>


----


## Plan our backup storage

Before installing the backup feature, prepare a separate backup destination.

Here is the information formatted as a Markdown table:

| Component | Example |
| :--- | :--- |
| **Server** | ``DC01`` |
| **Operating System** | ``C:`` |
| **Company Data** | ``D:`` |
| **Backup Disk** | ``E:`` |
| **Backup Label** | ``DC01_BACKUP`` |
| **Backup Tool** | Windows Server Backup |

---

## Structure
````
DC01
│
├── C:\
│   └── Windows Server
│
├── D:\
│   └── CompanyShares
│       ├── HR
│       ├── IT
│       ├── Finance
│       └── Sales
│
└── E:\
    └── Backup Destination
````


---


## Add a separate virtual hard disk

First in this **Power Off** our **Windows Server**:


<img width="1917" height="1077" alt="image" src="https://github.com/user-attachments/assets/47f93458-1739-4519-af42-cae4456228ac" />


<img width="882" height="892" alt="image" src="https://github.com/user-attachments/assets/f5d83c5c-de83-42bf-8987-1e531b7ffe7e" />


<img width="517" height="530" alt="image" src="https://github.com/user-attachments/assets/d20e563c-d52e-4f0a-be13-d3f5fde1a93e" />


<img width="521" height="525" alt="image" src="https://github.com/user-attachments/assets/b3603515-92b4-419a-a32b-08c0b6267bb2" />


<img width="507" height="527" alt="image" src="https://github.com/user-attachments/assets/c46bb7ed-88f8-455e-8cec-dcb4ebdcfd4b" />


<img width="511" height="521" alt="image" src="https://github.com/user-attachments/assets/fd12a336-bb9f-4e8a-85bd-3d05d8dc107f" />


<img width="512" height="522" alt="image" src="https://github.com/user-attachments/assets/37ff2992-727b-4d66-89e0-5d9a0a6bfa2b" />



Now we see new hard disk, then click `ÒK`:

<img width="882" height="901" alt="image" src="https://github.com/user-attachments/assets/36b35337-319c-432b-a01e-9080f184b244" />



---


## Initialize the new backup disk

After starting DC01, we need to make Windows recognize the new disk.


On **Windows Server** -> Open **Server Manager**, open **Computer Management**:

<img width="1916" height="872" alt="image" src="https://github.com/user-attachments/assets/569d6b27-1d44-4961-a373-1e0901a2917d" />


Then navigate to Disk Management:
````
Computer Management
    └── Storage
        └── Disk Management
````

<img width="1916" height="877" alt="image" src="https://github.com/user-attachments/assets/f3365ab2-5801-4910-a96f-8f557cffb721" />


Now we see our disk and new hard disk that we was added.


----


## Initialize the new disk

`Right-Click` on **Disk 1**:

<img width="1917" height="862" alt="image" src="https://github.com/user-attachments/assets/9f100aa9-7296-40e8-ad0f-3fae35ec5d08" />


<img width="500" height="390" alt="image" src="https://github.com/user-attachments/assets/f74f6105-dbf6-4e27-af75-6fbf270099f9" />



<img width="1917" height="855" alt="image" src="https://github.com/user-attachments/assets/ef7c8aa0-58b0-42b2-9ef1-e0bfce723d21" />


Now we see our disk 1 and can use it.


---


## Create a new volume

`Right-Click` on **Unallocated space**:

<img width="1917" height="872" alt="image" src="https://github.com/user-attachments/assets/97524295-2f0e-4816-84f5-6dca3a7b39af" />


<img width="617" height="487" alt="image" src="https://github.com/user-attachments/assets/e0482cfb-b54c-4771-9b6d-38733fba1dfb" />


<img width="617" height="485" alt="image" src="https://github.com/user-attachments/assets/9b570057-4063-4dcd-a071-c1a771836525" />



<img width="612" height="491" alt="image" src="https://github.com/user-attachments/assets/6f4382dd-39f0-4fe9-8157-c809217860f3" />



| Setting | Value / Selection |
| :--- | :--- |
| **Format this volume with the following settings** | Selected |
| **File system** | NTFS |
| **Allocation unit size** | Default |
| **Volume label** | DC01_BACKUP |
| **Perform a quick format** | Checked |
| **Enable file and folder compression** | Unchecked |

<img width="616" height="487" alt="image" src="https://github.com/user-attachments/assets/18fb9051-33d0-458f-af93-42a5bca2555c" />


Then click `Next`.

<img width="622" height="485" alt="image" src="https://github.com/user-attachments/assets/ef24efb3-635f-4926-a624-79a979c0e45d" />



Now we see our new hard disk:

<img width="1917" height="846" alt="image" src="https://github.com/user-attachments/assets/fe67bb2e-b1db-4fd0-973e-249be44f8a45" />


> **Note**: This lab uses an ``E:`` backup volume. For scheduled backups, we can select the ``Back up to a volume`` option and use this separate volume. Another option is a dedicated backup disk; that method formats and reserves the entire disk for Windows Server Backup. We will avoid that destructive option in the main walkthrough.



---

## Create a test file before backup

We must create the file before backing up the server. Otherwise the backup will not contain it.

Create a new folder, just ``Right-click`` an empty area inside ``C:`` -> Select **New** → **Folder** -> Name the **folder**:
````
BackupTest
````
Press **Enter**, then Open the **BackupTest** folder.
our folder location should be:
````
C:\BackupTest
````


The create file in those:
````
Important.txt
````
Content inside:
````
WINDOWS SERVER 2025
FULL SERVER BACKUP TEST

My name: Administrator
Backup Source: C:
Backup Destination: E:

This is my original important file.

I will delete this file after the backup.
Then I will restore it using Windows Server Backup.

Backup Test Version: 1
````

Press `Ctrl + S` to save.


---

