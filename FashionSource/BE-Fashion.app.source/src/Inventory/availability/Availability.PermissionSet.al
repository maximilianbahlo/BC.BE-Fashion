namespace BeTerna.Fashion.Inventory.Availability;

using BeTerna.Fashion.Inventory.Availability.Entry;
using BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Matrix;

permissionset 5079206 "Availability"
{
    Assignable = true;
    Caption = 'Availability', MaxLength = 30;
    Access = Public;

    Permissions =
        tabledata "Availability Entry" = RIDM,
        tabledata "Availability Apply Entry" = RIDM,
        tabledata "Availability Document Assigned" = RIDM,
        tabledata "Availability Parameter" = RIMD;
}
