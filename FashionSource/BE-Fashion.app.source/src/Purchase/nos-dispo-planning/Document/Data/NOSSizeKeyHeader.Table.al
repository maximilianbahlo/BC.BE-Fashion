namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Foundation.NoSeries;

table 5232595 "NOS Size Key Header"
{
    DataClassification = CustomerContent;
    Caption = 'NOS Size Key Header';
    LookupPageId = "NOS Size Key List";
    DrillDownPageId = "NOS Size Key List";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the number of the NOS size key.';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the NOS size key.';
        }
        field(3; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            ToolTip = 'Specifies the size run group for the NOS size key.';
            TableRelation = "BET FN Size Run Group";

            trigger OnValidate()
            begin
                CreateLines();
            end;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            PlanningSetup.Get(0);
            PlanningSetup.TestField("NOS Size Key Nos.");
            "No." := NoSeries.GetNextNo(PlanningSetup."NOS Size Key Nos.", 0D, true);
        end;
    end;

    trigger OnDelete()
    var
        SizeKeyLine: Record "NOS Size Key Line";
    begin
        SizeKeyLine.Reset();
        SizeKeyLine.SetRange("Header No.", "No.");
        SizeKeyLine.DeleteAll();
    end;

    procedure CreateLines()
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        if not DispoPlanNOSMgt.CreateNOSKeyLines("No.", "Size Run Group") then
            Rec := xRec;
    end;
}
