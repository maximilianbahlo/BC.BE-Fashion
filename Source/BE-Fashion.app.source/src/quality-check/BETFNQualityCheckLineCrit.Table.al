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
            Caption = 'Source Type';
        }
        field(2; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(3; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
        }
        field(4; "Source Document"; Integer)
        {
            Caption = 'Source Document';
        }
        field(5; "Criteria Line No."; Integer)
        {
            Caption = 'Criteria Line No.';
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(11; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; Colour; Code[35])
        {
            Caption = 'Colour Code';
        }
        field(13; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(14; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(15; "Colour Text"; Text[60])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Colour Code" = field(Colour),
                                                                                "Item No." = field("Item No.")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Quality Check Type"; Code[20])
        {
            Caption = 'Quality Check Type';
            TableRelation = "BET FN Quality Check Type";
        }
        field(21; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
        }
        field(30; "Check not o.k."; Boolean)
        {
            Caption = 'Check not o.k.';
            ToolTip = 'Specifies if the check is not ok.';
            trigger OnValidate()
            begin
                TestField("Check o.k.", false);
                TestField("Check o.k. (minor defects)", false);
                SetChecked(Rec)
            end;
        }
        field(31; Checked; Boolean)
        {
            Caption = 'Checked';
            ToolTip = 'Specifies if the line has been checked.';
        }
        field(32; "Check Date"; Date)
        {
            Caption = 'Check Date';
            ToolTip = 'Specifies the Check Date.';
        }
        field(33; "Check Time"; Time)
        {
            Caption = 'Check Time';
            ToolTip = 'Specifies the Check Time.';
        }
        field(34; "Checked by User"; Code[50])
        {
            Caption = 'Checked by User';
            ToolTip = 'Specifies the checking user.';
        }
        field(35; "Check o.k. (minor defects)"; Boolean)
        {
            Caption = 'Check o.k. (minor defects)';
            ToolTip = 'Specifies the Check o.k. (minor defects).';
            trigger OnValidate()
            begin
                TestField("Check o.k.", false);
                TestField("Check not o.k.", false);
                SetChecked(Rec);
            end;
        }
        field(36; "Check o.k."; Boolean)
        {
            Caption = 'Check o.k.';
            ToolTip = 'Specifies the Check o.k.';
            trigger OnValidate()
            begin
                TestField("Check not o.k.", false);
                TestField("Check o.k. (minor defects)", false);
                SetChecked(Rec);
            end;
        }
        field(37; "Measured By Code"; Code[20])
        {
            Caption = 'Measured By Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Measured By Code.';
        }
        field(38; "Measured by Name"; Text[50])
        {

            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Measured By Code")));
            Caption = 'Measured by Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Measured by Name.';
        }
        field(40; "Post Processing Needed"; Boolean)
        {
            Caption = 'Post Processing Needed';
            ToolTip = 'Specifies the Post Processing Needed.';
        }
        field(50; "Approved By Code"; Code[20])
        {
            Caption = 'Approved By Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Approved By Code.';
        }
        field(51; "Approved By Name"; Text[50])
        {

            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Approved By Code")));
            Caption = 'Approved By Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Approved By Name.';
        }
        field(60; "Quality Check Criteria"; Code[10])
        {
            Caption = 'Quality Check Criteria';
            TableRelation = "BET FN Quality Check Criteria";
        }
        field(61; "Quality Check Criteria Descr."; Text[50])
        {

            CalcFormula = lookup("BET FN Quality Check Criteria".Description where(Code = field("Quality Check Criteria")));
            Caption = 'Quality Check Criteria Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quality Check Criteria Description.';
        }
        field(100; "Revision No."; Integer)
        {
            BlankZero = true;
            Caption = 'Revision No.';
        }
        field(110; "Assigned Document Type"; Option)
        {
            Caption = 'Assigned Document Type';
            OptionCaption = 'Item,Purch. Order,Whs. Receipt,Job';
            OptionMembers = Item,"Purch. Order","Whs. Receipt",Job;
        }
        field(111; "Assigned Doc. No."; Code[20])
        {
            Caption = 'Assigned Doc. No.';
            TableRelation = if ("Assigned Document Type" = const(Item)) Item
            else
            if ("Assigned Document Type" = const("Purch. Order")) "Purchase Header"."No." where("Document Type" = const(Order))
            else
            if ("Assigned Document Type" = const("Whs. Receipt")) "Warehouse Receipt Line"."No."
            else
            if ("Assigned Document Type" = const(Job)) Job;
        }
        field(112; Comment; Text[250])
        {
            Caption = 'Comment';
            ToolTip = 'Specifies the Comment.';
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

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    local procedure SetChecked(var AssQualityCheckLineCrit_PT: Record "BET FN Quality Check Line Crit")
    begin
        AssQualityCheckLineCrit_PT.Validate(Checked, AssQualityCheckLineCrit_PT."Check o.k." or
                                                    AssQualityCheckLineCrit_PT."Check not o.k." or
                                                    AssQualityCheckLineCrit_PT."Check o.k. (minor defects)");

        if AssQualityCheckLineCrit_PT.Checked then begin
            AssQualityCheckLineCrit_PT."Check Date" := WorkDate();
            AssQualityCheckLineCrit_PT."Check Time" := Time();
            AssQualityCheckLineCrit_PT."Checked by User" := BETFNHelpersGeneral.ReturnUserId();
        end;
    end;
}

