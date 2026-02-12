table 5079421 "BET FN Shpg Stations Rel Rpt"
{
    Caption = 'Shpg Stations Rel Rpt';
    DataClassification = ToBeClassified;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Shipping Station Code"; Code[10])
        {
            Caption = 'Shipping Station Code';
            TableRelation = "BET FN Shipping Station".Code;
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Code of the Shipping Station', Comment = '%';
        }
        field(2; "Shipping Station Description"; Text[50])
        {
            Caption = 'Shipping Station Description';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("BET FN Shipping Station".Description where(Code = field("Shipping Station Code")));
            ToolTip = 'Description of the Shipping Station', Comment = '%';
        }
        field(3; "Report ID"; Integer)
        {
            Caption = 'Report ID';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Report));
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Report ID', Comment = '%';
        }
        field(4; "Report Caption"; Text[249])
        {
            Caption = 'Report Caption';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const(Report),
                                                                           "Object ID" = field("Report ID")));
            ToolTip = 'Caption of the Report', Comment = '%';
        }
        field(5; "Printer Name"; Text[80])
        {
            Caption = 'Printer Name';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the selected printer', Comment = '%';
            ObsoleteState = Pending;
            ObsoleteTag = '27.1';
            ObsoleteReason = '#43304 replaced by Printer [250]. Move to the new field immedialely.';

        }
        field(6; Printer; Text[250])
        {
            Caption = 'Printer Name';
            TableRelation = Printer.ID;
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the selected printer', Comment = '%';

        }
    }

    keys
    {
        key(PK; "Shipping Station Code", "Report ID")
        {
            Clustered = true;
        }
    }

}