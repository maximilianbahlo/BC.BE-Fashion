namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Permission;
using BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Inventory.Location;
permissionset 5138670 "Dispo NOS Planning"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Dispo NOS Planning', MaxLength = 30;
    Permissions = codeunit "Dispo Plan NOS Mgt" = x,
                  page "Dispo NOS Customer" = x,
                  page "Dispo NOS Header" = x,
                  page "Dispo NOS Headers" = x,
                  page "Dispo NOS Matrix" = x,
                  page "NOS Size Key Card" = x,
                  page "NOS Size Key List" = x,
                  page "NOS Size Key Matrix" = x,
                  query "Dispo NOS Hist Sales" = x,
                  table "BET FN Location Group" = x,
                  table "BET FN Location Assigned" = x,
                  table "BET FN Planning Setup" = x,
                  table "Dispo NOS Customer" = x,
                  table "Dispo NOS Header" = x,
                  table "Dispo NOS Line" = x,
                  table "Dispo NOS Matrix" = x,
                  table Location = x,
                  table "NOS Size Key Header" = x,
                  table "NOS Size Key Line" = x,
                  table "NOS Size Key Matrix" = x,
                  tabledata "BET FN Location Group" = R,
                  tabledata "BET FN Location Assigned" = R,
                  tabledata "BET FN Planning Setup" = R,
                  tabledata "Dispo NOS Customer" = rimd,
                  tabledata "Dispo NOS Header" = rimd,
                  tabledata "Dispo NOS Line" = rimD,
                  tabledata "Dispo NOS Matrix" = rimD,
                  tabledata Location = R,
                  tabledata "NOS Size Key Header" = rimd,
                  tabledata "NOS Size Key Line" = rimD,
                  tabledata "NOS Size Key Matrix" = rimD;
}
