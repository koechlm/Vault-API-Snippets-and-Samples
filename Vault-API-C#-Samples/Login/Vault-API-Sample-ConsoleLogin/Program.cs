using Autodesk.Connectivity.WebServices;
using Autodesk.Connectivity.WebServicesTools;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;


ServerIdentities mServerId = new ServerIdentities
{
    DataServer = "localhost",       //replace value by your server address or name
    FileServer = "localhost"
};
string mVaultName = "PDMC-Sample";
string mUserName = "Administrator";
string mPassword = "";
LicensingAgent mLicAgent = LicensingAgent.Client; //Adjust based on your available license type
WebServiceManager? mVault = null;
UserPasswordCredentials? mCred = null;

try
{
    mCred = new UserPasswordCredentials(mServerId, mVaultName, mUserName, mPassword, mLicAgent);
    mVault = new WebServiceManager(mCred);

    try
    {
        //query data, create files, folders, items... etc. here
        Console.WriteLine("Connected to Vault successfully.");
        
    }
    catch (Exception)
    {
        throw;
    }
    // release the license
    mVault.Dispose();
}
catch (Exception)
{
    throw;
}
Console.WriteLine("Press Enter to exit.");
// keep the console window open
Console.ReadLine();
