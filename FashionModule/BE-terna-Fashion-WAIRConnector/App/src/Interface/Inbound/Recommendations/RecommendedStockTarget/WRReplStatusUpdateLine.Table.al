namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;

/// <summary>
/// The "WR Repl. Status Update Line" table is used to store the line information for Status Updates to the replenishment received from the WAIR integration.
/// </summary>
table 5241093 "WR Repl. Status Update Line"
{
    Access = Public;
    Caption = 'WR Replenishment Status Update Line';
    DataClassification = CustomerContent;
    DataPerCompany = true;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "WR Repl. Status Update Ln SKU" = rd;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the value of the Document No. field.';
            TableRelation = "WR Repl. Status Update Hdr"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the value of the Line No. field.';
        }
        field(3; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            ToolTip = 'Specifies if the line should be ignored during processing.';
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the value of the Location Code field.';
            TableRelation = Location.Code;
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the value of the Item No. field.';
            TableRelation = Item."No.";
        }
        field(6; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the value of the Item Description field.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
        }
        field(7; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document line has an error.';
        }
        field(8; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour Code of the transmitted style.';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(1001; "Style Id"; Text[250])
        {
            Caption = 'Style Id';
            ToolTip = 'Specifies the Id of the style.';
        }
        field(1002; "Location Id"; Text[250])
        {
            Caption = 'Location Id';
            ToolTip = 'Specifies the Id of the location.';
        }
        field(1003; "Changed DateTime"; DateTime)
        {
            Caption = 'Changed DateTime';
            ToolTip = 'Specifies the UTC date and time when the activation status was changed.';
        }
        field(1020; "Replenishment Active"; Boolean)
        {
            Caption = 'Replenishment Active';
            ToolTip = 'Specifies the effective replenishment active status.';
        }
        field(1030; "Style Is Active"; Boolean)
        {
            Caption = 'Style Is Active';
            ToolTip = 'Specifies whether replenishment is active at the style level.';
        }
        field(1040; "Style Location Is Active"; Boolean)
        {
            Caption = 'Style Location Is Active';
            ToolTip = 'Specifies whether replenishment is active at the style-location level.';
        }
        field(1060; "Changed Level"; Text[20])
        {
            Caption = 'Changed Level';
            ToolTip = 'Specifies the level at which the change was made.';
        }
        field(1070; "Changed By"; Text[250])
        {
            Caption = 'Changed By';
            ToolTip = 'Specifies the source that made the change.';
        }
        field(1080; Reason; Text[2048])
        {
            Caption = 'Reason';
            ToolTip = 'Specifies the reason for the activation change.';
        }
        field(1090; "Start Date"; DateTime)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the start date of the activation period.';
        }
        field(1100; "End Date"; DateTime)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the end date of the activation period.';
        }
        field(1110; "Changed DateTime Parameter"; DateTime)
        {
            Caption = 'Changed DateTime Parameter';
            ToolTip = 'Specifies the query parameter date and time used to retrieve this activation change.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        ReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU";
    begin
        ReplStatusUpdateLnSKU.Reset();
        ReplStatusUpdateLnSKU.SetRange("Document No.", "Document No.");
        ReplStatusUpdateLnSKU.SetRange("Line No.", "Line No.");
        ReplStatusUpdateLnSKU.DeleteAll(false);
    end;
}