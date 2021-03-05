/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232600 "BET FN Advanced Text Mgt Hdr"
{
    // BEDAV TJ 20.06.13 Weiterentwicklung Textbausteine NAV-Standard
    // beterna KWE 11.07.19 - Texteditor ersetzt (verringerter Funktionsumfang bis AL-Konvertierung)

    Caption = 'Text Management Header';
    DrillDownPageID = "BET FN Advanced Text Mgt Lt";
    LookupPageID = "BET FN Advanced Text Mgt Lt";

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(3; "Source Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table';
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Table));

            trigger OnValidate()
            begin
                if "Source Table" = Database::Resource then begin
                    "Purchase Quote" := false;
                    "Purchase Invoice" := false;
                    "Purchase Order" := false;
                    "Purchase Credit Memo" := false;
                    "Purchase Blanket Order" := false;
                    "Purchase Return Order" := false;
                    "Prepmt. Purchase Invoice" := false;
                    "Prepmt. Purchase Credit Memo" := false;
                end;
            end;
        }
        field(4; "Source Field 1"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(5; "Source Field 2"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 2';
        }
        field(6; "Source Field 3"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 3';
        }
        field(7; "Source Field 4"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 4';
        }
        field(8; "Language Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Language Code';
            TableRelation = Language;

            trigger OnValidate()
            begin
                "All Language Codes" := "Language Code" = '';
            end;
        }
        field(9; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';
        }
        field(10; "Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Date';
        }
        field(11; "All Language Codes"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'All Language Codes';

            trigger OnValidate()
            var
                Language_LT: Record Language;
            begin
                if "All Language Codes" then
                    "Language Code" := ''
                else
                    if "Language Code" = '' then begin
                        Language_LT.SetRange("Windows Language ID", GlobalLanguage());
                        if Language_LT.FindFirst() then
                            "Language Code" := Language_LT.Code;
                    end;
            end;
        }
        field(12; "Source Field 1 Caption"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. Description';
        }
        field(13; "Source Field 2 Caption"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 2 Description';
        }
        field(14; "Source Field 3 Caption"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 3 Description';
        }
        field(15; "Source Field 4 Caption"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. 4 Description';
        }
        field(16; "Source Field 1 Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Field 1 Name';
        }
        field(17; "Source Field 2 Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Field 2 Name';
        }
        field(18; "Source Field 3 Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Field 3 Name';
        }
        field(19; "Source Field 4 Name"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Field 4 Name';
        }
        field(20; "Manually Text"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manually Text';
        }
        field(21; "Section Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Section Type';
            OptionCaption = 'Header,Line,Footer';
            OptionMembers = Header,Line,Footer;
        }
        field(22; "Text Category Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Category Code';
            TableRelation = "BET FN Adv Txt Mgt Tab Cat"."Category Code" WHERE("Source Table" = FIELD("Source Table"));

            trigger OnLookup()
            var
                AdvTextMgtTableCatAss_LT: Record "BET FN Adv Txt Mgt Tab Cat";
            begin
                if "Source Table" = 0 then
                    exit;

                AdvTextMgtTableCatAss_LT.Reset();
                AdvTextMgtTableCatAss_LT.SetRange("Source Table", "Source Table");
                if Page.RunModal(0, AdvTextMgtTableCatAss_LT) <> Action::LookupOK then
                    exit;

                "Text Category Code" := AdvTextMgtTableCatAss_LT."Category Code";
                ValidateTextCategoryCode("Source Table", "Text Category Code", AdvTextMgtTableCatAss_LT."Section Type");
            end;

            trigger OnValidate()
            begin
                if ("Text Category Code" <> xRec."Text Category Code") then begin
                    ValidateTextCategoryCode("Source Table", "Text Category Code", -1);
                end;
            end;
        }
        field(23; "Text Category Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Advanced Text Mgt Cat".Description WHERE(Code = FIELD("Text Category Code")));
            Caption = 'Text Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Opt. Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'optional Description';
        }
        field(25; "Originally Table No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Originally Table No.';
            TableRelation = AllObj."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(101; "Sales Quote"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Quote';
        }
        field(102; "Sales Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Invoice';
        }
        field(103; "Sales Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order';
        }
        field(104; "Sales Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Credit Memo';
        }
        field(105; "Sales Blanket Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Blanket Order';
        }
        field(106; "Sales Return Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Return Order';
        }
        field(107; "Prepmt. Sales Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepmt. Sales Invoice';
        }
        field(108; "Prepmt. Sales Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepmt. Sales Credit Memo';
        }
        field(201; "Purchase Quote"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Quote';

            trigger OnValidate()
            begin
                if "Purchase Quote" then
                    NoResourcePurch();
            end;
        }
        field(202; "Purchase Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Invoice';

            trigger OnValidate()
            begin
                if "Purchase Invoice" then
                    NoResourcePurch();
            end;
        }
        field(203; "Purchase Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order';

            trigger OnValidate()
            begin
                if "Purchase Order" then
                    NoResourcePurch();
            end;
        }
        field(204; "Purchase Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Credit Memo';

            trigger OnValidate()
            begin
                if "Prepmt. Sales Credit Memo" then
                    NoResourcePurch();
            end;
        }
        field(205; "Purchase Blanket Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Blanket Order';

            trigger OnValidate()
            begin
                if "Purchase Blanket Order" then
                    NoResourcePurch();
            end;
        }
        field(206; "Purchase Return Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Return Order';

            trigger OnValidate()
            begin
                if "Purchase Return Order" then
                    NoResourcePurch();
            end;
        }
        field(207; "Prepmt. Purchase Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepmt. Purchase Invoice';

            trigger OnValidate()
            begin
                if "Prepmt. Purchase Invoice" then
                    NoResourcePurch();
            end;
        }
        field(208; "Prepmt. Purchase Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prepmt. Purchase Credit Memo';

            trigger OnValidate()
            begin
                if "Prepmt. Purchase Credit Memo" then
                    NoResourcePurch();
            end;
        }
        field(301; Reminder; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Reminder';
        }
        field(302; "Delivery Reminder"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Reminder';
        }
        field(303; "Finance Charge Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finance Charge Memo';
        }
        field(304; "Service Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Service Order';
        }
        field(305; "Service Quote"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Service Quote';
        }
        field(306; "Service Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Service Invoice';
        }
        field(307; "Service Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Service Credit Memo';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Language Code", "All Language Codes", "Starting Date", "Ending Date")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        AdvancedTextMgtLine_LT: Record "BET FN Advanced Text Mgt Ln";
    begin
        AdvancedTextMgtLine_LT.Reset();
        AdvancedTextMgtLine_LT.SetRange("Advanced Text Mgt. No.", "Entry No.");
        if not AdvancedTextMgtLine_LT.IsEmpty() then
            AdvancedTextMgtLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        AdvancedTextMgtHeader_LT: Record "BET FN Advanced Text Mgt Hdr";
    begin
        if "Entry No." = 0 then begin
            AdvancedTextMgtHeader_LT.Reset();
            if AdvancedTextMgtHeader_LT.FindLast() then
                "Entry No." := AdvancedTextMgtHeader_LT."Entry No." + 1
            else
                "Entry No." := 1;
        end else
            "Entry No." := "Entry No." + 1;

        if "Starting Date" = 0D then
            "Starting Date" := Today();
    end;

    trigger OnRename()
    var
        YouCannotRenameErr: Label 'You cannot rename an %1.', Comment = '%1: AdvancedTextMgtHeader';
    begin
        Error(YouCannotRenameErr, TableCaption());
    end;


    local procedure NoResourcePurch()
    var
        YouCannotPurchaseResourcesErr: Label 'You cannot purchase resources.';
    begin
        if "Source Table" = Database::Resource then
            Error(YouCannotPurchaseResourcesErr);
    end;

    [Scope('OnPrem')]
    procedure EditTextLines()
    var
        AdvancedTextMgtLine_LT: Record "BET FN Advanced Text Mgt Ln";
        TempCommentLine_LTT: Record "Comment Line" temporary;
        BigTextDialog_LP: Page "BET FN BigText Dialog";
        LineDistance_L: Integer;
    begin
        LineDistance_L := 10000;

        TempCommentLine_LTT.Reset();
        TempCommentLine_LTT.DeleteAll();

        AdvancedTextMgtLine_LT.Reset();
        AdvancedTextMgtLine_LT.SetRange("Advanced Text Mgt. No.", "Entry No.");
        if AdvancedTextMgtLine_LT.FindSet(false, false) then begin
            repeat
                TempCommentLine_LTT."Line No." := TempCommentLine_LTT."Line No." + 1;
                TempCommentLine_LTT.Comment := AdvancedTextMgtLine_LT.Text;
                TempCommentLine_LTT.Insert();
            until AdvancedTextMgtLine_LT.Next() = 0;
        end;

        // TODO beterna KWE 11.07.19 - Derzeit eingeschränkter Funktionsumfang bis AL-Konvertierung
        BigTextDialog_LP.AddBigTextLines(TempCommentLine_LTT);
        if BigTextDialog_LP.RunModal() = Action::OK then begin
            BigTextDialog_LP.GetBigTextLines(TempCommentLine_LTT);
            if not AdvancedTextMgtLine_LT.IsEmpty() then
                AdvancedTextMgtLine_LT.DeleteAll();
            if TempCommentLine_LTT.Find('-') then begin
                repeat
                    AdvancedTextMgtLine_LT.Init();
                    AdvancedTextMgtLine_LT."Advanced Text Mgt. No." := "Entry No.";
                    AdvancedTextMgtLine_LT."Line No." := AdvancedTextMgtLine_LT."Line No." + LineDistance_L;
                    AdvancedTextMgtLine_LT.Text := TempCommentLine_LTT.Comment;
                    AdvancedTextMgtLine_LT.Insert(true);
                until TempCommentLine_LTT.Next() = 0;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetSource(SourceArray_P: array[4, 3] of Text; TableNo_P: Integer)
    var
        i: Integer;
    begin
        for i := 1 to ArrayLen(SourceArray_P) do begin
            case i of
                1:
                    begin
                        "Source Field 1 Name" := SourceArray_P[i] [1];
                        "Source Field 1 Caption" := SourceArray_P[i] [2];
                        "Source Field 1" := SourceArray_P[i] [3];
                    end;
                2:
                    begin
                        "Source Field 2 Name" := SourceArray_P[i] [1];
                        "Source Field 2 Caption" := SourceArray_P[i] [2];
                        "Source Field 2" := SourceArray_P[i] [3];
                    end;
                3:
                    begin
                        "Source Field 3 Name" := SourceArray_P[i] [1];
                        "Source Field 3 Caption" := SourceArray_P[i] [2];
                        "Source Field 3" := SourceArray_P[i] [3];
                    end;
                4:
                    begin
                        "Source Field 4 Name" := SourceArray_P[i] [1];
                        "Source Field 4 Caption" := SourceArray_P[i] [2];
                        "Source Field 4" := SourceArray_P[i] [3];
                    end;
            end;
        end;

        "Source Table" := TableNo_P;
    end;

    [Scope('OnPrem')]
    procedure ValidateTextCategoryCode(SourceTableNo_P: Integer; TextCategoryCode_P: Code[10]; SectionType_P: Integer)
    var
        AdvTextMgtTableCatAss_LT: Record "BET FN Adv Txt Mgt Tab Cat";
    begin
        AdvTextMgtTableCatAss_LT.Reset();
        AdvTextMgtTableCatAss_LT.SetRange("Source Table", SourceTableNo_P);
        AdvTextMgtTableCatAss_LT.SetRange("Category Code", TextCategoryCode_P);
        if SectionType_P >= 0 then
            AdvTextMgtTableCatAss_LT.SetRange("Section Type", SectionType_P);

        if AdvTextMgtTableCatAss_LT.FindFirst() then begin
            //Verkauf
            "Sales Quote" := AdvTextMgtTableCatAss_LT."Sales Quote";
            "Sales Invoice" := AdvTextMgtTableCatAss_LT."Sales Invoice";
            "Sales Order" := AdvTextMgtTableCatAss_LT."Sales Order";
            "Sales Credit Memo" := AdvTextMgtTableCatAss_LT."Sales Credit Memo";
            "Sales Blanket Order" := AdvTextMgtTableCatAss_LT."Sales Blanket Order";
            "Sales Return Order" := AdvTextMgtTableCatAss_LT."Sales Return Order";
            "Prepmt. Sales Invoice" := AdvTextMgtTableCatAss_LT."Prepmt. Sales Invoice";
            "Prepmt. Sales Credit Memo" := AdvTextMgtTableCatAss_LT."Prepmt. Sales Credit Memo";

            //Einkauf
            "Purchase Quote" := AdvTextMgtTableCatAss_LT."Purchase Quote";
            "Purchase Invoice" := AdvTextMgtTableCatAss_LT."Purchase Invoice";
            "Purchase Order" := AdvTextMgtTableCatAss_LT."Purchase Order";
            "Purchase Credit Memo" := AdvTextMgtTableCatAss_LT."Purchase Credit Memo";
            "Purchase Blanket Order" := AdvTextMgtTableCatAss_LT."Purchase Blanket Order";
            "Purchase Return Order" := AdvTextMgtTableCatAss_LT."Purchase Return Order";
            "Prepmt. Purchase Invoice" := AdvTextMgtTableCatAss_LT."Prepmt. Purchase Invoice";
            "Prepmt. Purchase Credit Memo" := AdvTextMgtTableCatAss_LT."Prepmt. Purchase Credit Memo";

            //Service
            Reminder := AdvTextMgtTableCatAss_LT.Reminder;
            "Delivery Reminder" := AdvTextMgtTableCatAss_LT."Delivery Reminder";
            "Finance Charge Memo" := AdvTextMgtTableCatAss_LT."Finance Charge Memo";
            "Service Order" := AdvTextMgtTableCatAss_LT."Service Order";
            "Service Quote" := AdvTextMgtTableCatAss_LT."Service Quote";
            "Service Invoice" := AdvTextMgtTableCatAss_LT."Service Invoice";
            "Service Credit Memo" := AdvTextMgtTableCatAss_LT."Service Credit Memo";

            "Section Type" := AdvTextMgtTableCatAss_LT."Section Type";
            "Opt. Description" := AdvTextMgtTableCatAss_LT.Description;
        end;
    end;
}

