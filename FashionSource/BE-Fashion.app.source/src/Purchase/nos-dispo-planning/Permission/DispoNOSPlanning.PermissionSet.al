namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Permission;
using BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
permissionset 5138670 "Dispo NOS Planning"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Dispo NOS Planning', MaxLength = 30;
    Permissions = table "Dispo NOS Header" = x,
                  table "Dispo NOS Line" = x,
                  table "Dispo NOS Matrix" = x,
                  table "Dispo NOS Customer" = x,
                  table "NOS Size Key Header" = x,
                  table "NOS Size Key Line" = x,
                  table "NOS Size Key Matrix" = x,
                  page "Dispo NOS Header" = x,
                  page "Dispo NOS Headers" = x,
                  page "Dispo NOS Matrix" = x,
                  page "Dispo NOS Customer" = x,
                  page "NOS Size Key List" = x,
                  page "NOS Size Key Matrix" = x,
                  page "NOS Size Key Card" = x,
                  codeunit "Dispo Plan NOS Mgt" = x,
                  query "Dispo NOS Hist Sales" = x,
                  tabledata "Dispo NOS Header" = rimd,
                  tabledata "Dispo NOS Line" = rimD,
                  tabledata "Dispo NOS Matrix" = rimD,
                  tabledata "Dispo NOS Customer" = rimd,
                  tabledata "NOS Size Key Header" = rimd,
                  tabledata "NOS Size Key Line" = rimD,
                  tabledata "NOS Size Key Matrix" = rimD;
}
