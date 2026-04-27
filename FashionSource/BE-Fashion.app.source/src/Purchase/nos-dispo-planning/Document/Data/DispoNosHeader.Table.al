namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;

table 5232588 "Dispo NOS Header"
{
    DataClassification = CustomerContent;
    Caption = 'Dispo NOS Header';
    LookupPageId = "Dispo NOS Headers";
    DrillDownPageId = "Dispo NOS Headers";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the number of the Dispo NOS document.';
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            ToolTip = 'Specifies the number series used for generating document numbers.';
            TableRelation = "No. Series";
            Editable = false;
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the Dispo NOS document.';
        }
        field(4; Status; Enum "Dispo NOS Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the status of the document. Open documents can be edited, released documents are locked.';
        }
        field(5; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the start date for the NOS planning period.';
        }
        field(6; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the end date for the NOS planning period.';
        }
        field(7; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            ToolTip = 'Specifies the number of the vendor for the NOS planning.';
            TableRelation = Vendor;
        }
        field(8; "Item No. Filter"; Text[250])
        {
            Caption = 'Item No. Filter';
            ToolTip = 'Specifies a filter for items to include in the NOS planning.';
            TableRelation = Item;
            ValidateTableRelation = false;
        }
        field(9; "Variant Filter"; Text[250])
        {
            Caption = 'Variant Filter';
            ToolTip = 'Specifies a filter for item variants to include in the NOS planning.';
            TableRelation = "Item Variant";
            ValidateTableRelation = false;
        }
        field(12; "Colour Filter"; Text[250])
        {
            Caption = 'Colour Filter';
            ToolTip = 'Specifies a filter for colours to include in the NOS planning. Only colours assigned to the filtered items are available.';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No. Filter"));
            ValidateTableRelation = false;
        }
        field(10; "Order Costs Fix"; Decimal)
        {
            Caption = 'Order Costs Fix';
            ToolTip = 'Specifies the fixed order costs used in NOS planning calculations.';
        }
        field(11; "Interest And Whse. Charges"; Decimal)
        {
            Caption = 'Interest And Whse. Charges';
            ToolTip = 'Specifies the interest and warehouse charges used in NOS planning calculations.';
        }
        field(16; "Show Customer Lines"; Boolean)
        {
            Caption = 'Show Customer Lines';
            ToolTip = 'Specifies whether to show customer lines in the NOS planning.';
        }
        field(17; "Vendor Lead Time Calculation"; DateFormula)
        {
            Caption = 'Vendor Lead Time Calculation';
            ToolTip = 'Specifies the lead time calculation from the vendor.';
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor."Lead Time Calculation" where("No." = field("Vendor No.")));
            Editable = false;
        }
        field(18; "Location Group"; Code[10])
        {
            Caption = 'Location Group';
            ToolTip = 'Specifies the location group for the NOS planning.';
            TableRelation = "BET FN Location Group";
        }
        field(19; "NOS Planning Type"; Enum "Dispo NOS Planning Type")
        {
            Caption = 'Planning Type';
            ToolTip = 'Specifies the NOS planning type, either by Item Variant or by Item Colour.';
        }
        field(20; "NOS Period Type"; Enum "Dispo NOS Period Type")
        {
            Caption = 'Period Type';
            ToolTip = 'Specifies the NOS period type, either by Week, Decade or by Month.';
        }
        field(21; "NOS Size Key"; Code[20])
        {
            Caption = 'Size Key';
            ToolTip = 'Specifies the NOS size key used for size distribution in NOS planning.';
            TableRelation = "NOS Size Key Header";
        }
        field(22; "Periods Before"; Integer)
        {
            Caption = 'Periods Before';
            ToolTip = 'Specifies the number of periods before the current period to display in the NOS planning matrix.';
            InitValue = 6;
            MinValue = 1;
            MaxValue = 34;

            trigger OnValidate()
            begin
                TestTotalWeeksLimit();
            end;
        }
        field(23; "Periods After"; Integer)
        {
            Caption = 'Periods After';
            ToolTip = 'Specifies the number of periods after the current period to display in the NOS planning matrix.';
            InitValue = 6;
            MinValue = 1;
            MaxValue = 34;

            trigger OnValidate()
            begin
                TestTotalWeeksLimit();
            end;
        }
        field(24; "Colour Season"; Code[10])
        {
            Caption = 'Colour Season';
            ToolTip = 'Specifies the colour season filter. Only colours assigned to this season will be included when creating lines.';
            TableRelation = "BET FN Season";
        }
        field(25; "Coverage (Periods)"; Integer)
        {
            Caption = 'Coverage (Periods)';
            ToolTip = 'Specifies the number of future periods to check for shortfall (closing inventory < 0). A value of 0 means check all periods.';
            MinValue = 0;
            InitValue = 0;

            trigger OnValidate()
            var
                DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
            begin
                DispoPlanNOSMgt.CalcShortfall(Rec);
            end;
        }
        field(26; "Has Shortfall"; Boolean)
        {
            Caption = 'Has Shortfall';
            ToolTip = 'Specifies whether any colour in this document has a closing inventory below zero within the coverage period.';
            Editable = false;
        }
        field(27; "Hide Covered Colours"; Boolean)
        {
            Caption = 'Hide Covered Colours';
            ToolTip = 'Specifies whether to hide colours that have sufficient coverage (no shortfall) in the matrix view.';
        }
        field(28; "Show Advice Lines"; Boolean)
        {
            Caption = 'Show Advice Lines';
            ToolTip = 'Specifies whether to show advice lines in the NOS planning matrix.';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No. Filter", "Start Date")
        {
            MaintainSiftIndex = false;
        }

    }

    trigger OnInsert()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        NoSeries: Codeunit "No. Series";
    begin
        PlanningSetup.Get(0);
        if "No." = '' then begin
            PlanningSetup.TestField("No. Series Dispo NOS");
            "No." := NoSeries.GetNextNo(PlanningSetup."No. Series Dispo NOS", 0D, true);
        end;
        "NOS Planning Type" := PlanningSetup."NOS Planning Type";
        "NOS Period Type" := PlanningSetup."NOS Period Type";
        if PlanningSetup."NOS Plan Def Periods Before" > 0 then
            "Periods Before" := PlanningSetup."NOS Plan Def Periods Before"
        else
            "Periods Before" := 6;
        if PlanningSetup."NOS Plan Def Periods After" > 0 then
            "Periods After" := PlanningSetup."NOS Plan Def Periods After"
        else
            "Periods After" := 6;
    end;

    local procedure TestTotalWeeksLimit()
    var
        TotalWeeksExceedErr: Label 'The total number of week columns (%1) must not exceed 36.', Comment = '%1 = Total weeks';
    begin
        if "Periods Before" + 1 + "Periods After" > 36 then
            Error(TotalWeeksExceedErr, "Periods Before" + 1 + "Periods After");
    end;

    trigger OnDelete()
    var
        DispoNOSLine: Record "Dispo NOS Line";
        DispoNOSCustomer: Record "Dispo NOS Customer";
    begin
        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", "No.");
        DispoNOSLine.DeleteAll();

        DispoNOSCustomer.Reset();
        DispoNOSCustomer.SetRange("Document No.", "No.");
        DispoNOSCustomer.DeleteAll();
    end;
}