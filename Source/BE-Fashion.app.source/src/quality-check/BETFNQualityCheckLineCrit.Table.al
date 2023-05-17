/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407595 "BET FN Quality Check Line Crit"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Ass.Quality Check Line Criteria';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(2; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(3; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
        field(4; "Source Document"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document';
        }
        field(5; "Criteria Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Criteria Line No.';
        }
        field(10; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(11; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(13; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(14; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(15; "Colour Text"; Text[60])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Colour Code" = FIELD(Colour),
                                                                                "Item No." = FIELD("Item No.")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Quality Check Type"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Type';
            TableRelation = "BET FN Quality Check Type";
        }
        field(21; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
        }
        field(30; "Check not o.k."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check not o.k.';

            trigger OnValidate()
            begin
                TestField("Check o.k.", false);
                TestField("Check o.k. (minor defects)", false);
                SetChecked(Rec)
            end;
        }
        field(31; Checked; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Checked';
        }
        field(32; "Check Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Date';
        }
        field(33; "Check Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Time';
        }
        field(34; "Checked by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Checked by User';
        }
        field(35; "Check o.k. (minor defects)"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check o.k. (minor defects)';

            trigger OnValidate()
            begin
                TestField("Check o.k.", false);
                TestField("Check not o.k.", false);
                SetChecked(Rec);
            end;
        }
        field(36; "Check o.k."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check o.k.';

            trigger OnValidate()
            begin
                TestField("Check not o.k.", false);
                TestField("Check o.k. (minor defects)", false);
                SetChecked(Rec);
            end;
        }
        field(37; "Measured By Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Measured By Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(38; "Measured by Name"; Text[50])
        {

            CalcFormula = Lookup("Salesperson/Purchaser".Name WHERE(Code = FIELD("Measured By Code")));
            Caption = 'Measured by Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "Post Processing Needed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Processing Needed';
        }
        field(50; "Approved By Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Approved By Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(51; "Approved By Name"; Text[50])
        {

            CalcFormula = Lookup("Salesperson/Purchaser".Name WHERE(Code = FIELD("Approved By Code")));
            Caption = 'Approved By Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "Quality Check Criteria"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Criteria';
            TableRelation = "BET FN Quality Check Criteria";
        }
        field(61; "Quality Check Criteria Descr."; Text[50])
        {

            CalcFormula = Lookup("BET FN Quality Check Criteria".Description WHERE(Code = FIELD("Quality Check Criteria")));
            Caption = 'Quality Check Criteria Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Revision No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Revision No.';
        }
        field(110; "Assigned Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Document Type';
            OptionCaption = 'Item,Purch. Order,Whs. Receipt,Job';
            OptionMembers = Item,"Purch. Order","Whs. Receipt",Job;
        }
        field(111; "Assigned Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Doc. No.';
            TableRelation = if ("Assigned Document Type" = CONST(Item)) Item
            else
            if ("Assigned Document Type" = CONST("Purch. Order")) "Purchase Header"."No." WHERE("Document Type" = CONST(Order))
            else
            if ("Assigned Document Type" = CONST("Whs. Receipt")) "Warehouse Receipt Line"."No."
            else
            if ("Assigned Document Type" = CONST(Job)) Job;
        }
        field(112; Comment; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
        }
    }

    keys
    {
        key(Key1; "Source Type", "Source Line No.", "Source No.", "Criteria Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    local procedure SetChecked(var AssQualityCheckLineCrit_PT: Record "BET FN Quality Check Line Crit")
    begin
        AssQualityCheckLineCrit_PT.Validate(Checked, AssQualityCheckLineCrit_PT."Check o.k." or
                                                    AssQualityCheckLineCrit_PT."Check not o.k." or
                                                    AssQualityCheckLineCrit_PT."Check o.k. (minor defects)");

        if AssQualityCheckLineCrit_PT.Checked then begin
            AssQualityCheckLineCrit_PT."Check Date" := WorkDate();
            AssQualityCheckLineCrit_PT."Check Time" := Time();
            AssQualityCheckLineCrit_PT."Checked by User" := UserId();
        end;
    end;
}

