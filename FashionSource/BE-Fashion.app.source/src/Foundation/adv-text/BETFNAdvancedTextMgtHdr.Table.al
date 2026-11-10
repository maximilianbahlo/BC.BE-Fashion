/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
table 5232600 "BET FN Advanced Text Mgt Hdr"
{

    Caption = 'Text Management Header';
    DrillDownPageId = "BET FN Advanced Text Mgt Lt";
    LookupPageId = "BET FN Advanced Text Mgt Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Adv Txt Mgt Tab Cat" = r,
        tabledata "BET FN Advanced Text Mgt Hdr" = r,
        tabledata "BET FN Advanced Text Mgt Ln" = rid,
        tabledata "Language" = r;

    fields
    {
        field(1; "Entry No."; BigInteger)
        {
            Caption = 'Entry No.';
        }
        field(3; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));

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
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source Field 1.';
        }
        field(5; "Source Field 2"; Text[30])
        {
            Caption = 'Source No. 2';
            ToolTip = 'Specifies the Source Field 2.';
        }
        field(6; "Source Field 3"; Text[30])
        {
            Caption = 'Source No. 3';
            ToolTip = 'Specifies the Source Field 3.';
        }
        field(7; "Source Field 4"; Text[30])
        {
            Caption = 'Source No. 4';
            ToolTip = 'Specifies the Source Field 4.';
        }
        field(8; "Language Code"; Code[10])
        {
            Caption = 'Language Code';
            TableRelation = Language;
            ToolTip = 'Specifies the Language Code.';
            trigger OnValidate()
            begin
                "All Language Codes" := "Language Code" = '';
            end;
        }
        field(9; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the Starting Date.';
        }
        field(10; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            ToolTip = 'Specifies the Ending Date.';
        }
        field(11; "All Language Codes"; Boolean)
        {
            Caption = 'All Language Codes';
            ToolTip = 'Specifies the All Language Codes.';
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
            Caption = 'Source No. Description';
        }
        field(13; "Source Field 2 Caption"; Text[100])
        {
            Caption = 'Source No. 2 Description';
        }
        field(14; "Source Field 3 Caption"; Text[100])
        {
            Caption = 'Source No. 3 Description';
        }
        field(15; "Source Field 4 Caption"; Text[100])
        {
            Caption = 'Source No. 4 Description';
        }
        field(16; "Source Field 1 Name"; Text[30])
        {
            Caption = 'Source Field 1 Name';
        }
        field(17; "Source Field 2 Name"; Text[30])
        {
            Caption = 'Source Field 2 Name';
        }
        field(18; "Source Field 3 Name"; Text[30])
        {
            Caption = 'Source Field 3 Name';
        }
        field(19; "Source Field 4 Name"; Text[30])
        {
            Caption = 'Source Field 4 Name';
        }
        field(20; "Manually Text"; Boolean)
        {
            Caption = 'Manually Text';
            ToolTip = 'Specifies the Manually Text.';
        }
        field(21; "Section Type"; Option)
        {
            Caption = 'Section Type';
            OptionCaption = 'Header,Line,Footer';
            OptionMembers = Header,Line,Footer;
            ToolTip = 'Specifies the Section Type.';
        }
        field(22; "Text Category Code"; Code[10])
        {
            Caption = 'Category Code';
            TableRelation = "BET FN Adv Txt Mgt Tab Cat"."Category Code" where("Source Table" = field("Source Table"));
            ToolTip = 'Specifies the Text Category Code.';
            trigger OnLookup()
            var
                BETFNAdvTxtMgtTabCat: Record "BET FN Adv Txt Mgt Tab Cat";
            begin
                if "Source Table" = 0 then
                    exit;

                BETFNAdvTxtMgtTabCat.Reset();
                BETFNAdvTxtMgtTabCat.SetRange("Source Table", "Source Table");
                if Page.RunModal(0, BETFNAdvTxtMgtTabCat) <> Action::LookupOK then
                    exit;

                "Text Category Code" := BETFNAdvTxtMgtTabCat."Category Code";
                ValidateTextCategoryCode("Source Table", "Text Category Code", BETFNAdvTxtMgtTabCat."Section Type");
            end;

            trigger OnValidate()
            begin
                if ("Text Category Code" <> xRec."Text Category Code") then
                    ValidateTextCategoryCode("Source Table", "Text Category Code", -1);
            end;
        }
        field(23; "Text Category Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Advanced Text Mgt Cat".Description where(Code = field("Text Category Code")));
            Caption = 'Text Category Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Text Category Description.';
        }
        field(24; "Opt. Description"; Text[50])
        {
            Caption = 'optional Description';
            ToolTip = 'Specifies the Opt. Description.';
        }
        field(25; "Originally Table No."; Integer)
        {
            Caption = 'Originally Table No.';
            TableRelation = AllObj."Object ID" where("Object Type" = const(Table));
        }
        field(101; "Sales Quote"; Boolean)
        {
            Caption = 'Sales Quote';
            ToolTip = 'Specifies the Sales Quote.';
        }
        field(102; "Sales Invoice"; Boolean)
        {
            Caption = 'Sales Invoice';
            ToolTip = 'Specifies the Sales Invoice.';
        }
        field(103; "Sales Order"; Boolean)
        {
            Caption = 'Sales Order';
            ToolTip = 'Specifies the Sales Order.';
        }
        field(104; "Sales Credit Memo"; Boolean)
        {
            Caption = 'Sales Credit Memo';
            ToolTip = 'Specifies the Sales Credit Memo.';
        }
        field(105; "Sales Blanket Order"; Boolean)
        {
            Caption = 'Sales Blanket Order';
            ToolTip = 'Specifies the Sales Blanket Order.';
        }
        field(106; "Sales Return Order"; Boolean)
        {
            Caption = 'Sales Return Order';
            ToolTip = 'Specifies the Sales Return Order.';
        }
        field(107; "Prepmt. Sales Invoice"; Boolean)
        {
            Caption = 'Prepmt. Sales Invoice';
            ToolTip = 'Specifies the Prepmt. Sales Invoice.';
        }
        field(108; "Prepmt. Sales Credit Memo"; Boolean)
        {
            Caption = 'Prepmt. Sales Credit Memo';
            ToolTip = 'Specifies the Prepmt. Sales Credit Memo.';
        }
        field(201; "Purchase Quote"; Boolean)
        {
            Caption = 'Purchase Quote';
            ToolTip = 'Specifies the Purchase Quote.';
            trigger OnValidate()
            begin
                if "Purchase Quote" then
                    NoResourcePurch();
            end;
        }
        field(202; "Purchase Invoice"; Boolean)
        {
            Caption = 'Purchase Invoice';
            ToolTip = 'Specifies the Purchase Invoice.';
            trigger OnValidate()
            begin
                if "Purchase Invoice" then
                    NoResourcePurch();
            end;
        }
        field(203; "Purchase Order"; Boolean)
        {
            Caption = 'Purchase Order';
            ToolTip = 'Specifies the Purchase Order.';
            trigger OnValidate()
            begin
                if "Purchase Order" then
                    NoResourcePurch();
            end;
        }
        field(204; "Purchase Credit Memo"; Boolean)
        {
            Caption = 'Purchase Credit Memo';
            ToolTip = 'Specifies the Purchase Credit Memo.';
            trigger OnValidate()
            begin
                if "Prepmt. Sales Credit Memo" then
                    NoResourcePurch();
            end;
        }
        field(205; "Purchase Blanket Order"; Boolean)
        {
            Caption = 'Purchase Blanket Order';
            ToolTip = 'Specifies the Purchase Blanket Order.';
            trigger OnValidate()
            begin
                if "Purchase Blanket Order" then
                    NoResourcePurch();
            end;
        }
        field(206; "Purchase Return Order"; Boolean)
        {
            Caption = 'Purchase Return Order';
            ToolTip = 'Specifies the Purchase Return Order.';
            trigger OnValidate()
            begin
                if "Purchase Return Order" then
                    NoResourcePurch();
            end;
        }
        field(207; "Prepmt. Purchase Invoice"; Boolean)
        {
            Caption = 'Prepmt. Purchase Invoice';
            ToolTip = 'Specifies the Prepmt. Purchase Invoice.';
            trigger OnValidate()
            begin
                if "Prepmt. Purchase Invoice" then
                    NoResourcePurch();
            end;
        }
        field(208; "Prepmt. Purchase Credit Memo"; Boolean)
        {
            Caption = 'Prepmt. Purchase Credit Memo';
            ToolTip = 'Specifies the Prepmt. Purchase Credit Memo.';
            trigger OnValidate()
            begin
                if "Prepmt. Purchase Credit Memo" then
                    NoResourcePurch();
            end;
        }
        field(301; Reminder; Boolean)
        {
            Caption = 'Reminder';
        }
        field(302; "Delivery Reminder"; Boolean)
        {
            Caption = 'Delivery Reminder';
        }
        field(303; "Finance Charge Memo"; Boolean)
        {
            Caption = 'Finance Charge Memo';
        }
        field(304; "Service Order"; Boolean)
        {
            Caption = 'Service Order';
        }
        field(305; "Service Quote"; Boolean)
        {
            Caption = 'Service Quote';
        }
        field(306; "Service Invoice"; Boolean)
        {
            Caption = 'Service Invoice';
        }
        field(307; "Service Credit Memo"; Boolean)
        {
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
        BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln";
    begin
        BETFNAdvancedTextMgtLn.Reset();
        BETFNAdvancedTextMgtLn.SetRange("Advanced Text Mgt. No.", "Entry No.");
        if not BETFNAdvancedTextMgtLn.IsEmpty() then
            BETFNAdvancedTextMgtLn.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
    begin
        if "Entry No." = 0 then begin
            BETFNAdvancedTextMgtHdr.Reset();
            if BETFNAdvancedTextMgtHdr.FindLast() then
                "Entry No." := BETFNAdvancedTextMgtHdr."Entry No." + 1
            else
                "Entry No." := 1;
        end else
            "Entry No." := "Entry No." + 1;

        if "Starting Date" = 0D then
            "Starting Date" := WorkDate();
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

    /// <summary>
    /// Edit Text Lines.
    /// </summary>
    procedure EditTextLines()
    var
        BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln";
        TypeHelper: Codeunit "Type Helper";
        BETFNBigTextDialog: Page "BET FN BigText Dialog";
        BigText: BigText;
        EditedBigText: BigText;
        HasLine: Boolean;
    begin
        BETFNAdvancedTextMgtLn.Reset();
        BETFNAdvancedTextMgtLn.SetRange("Advanced Text Mgt. No.", "Entry No.");
        if BETFNAdvancedTextMgtLn.FindSet(false) then
            repeat
                if HasLine then
                    BigText.AddText(TypeHelper.CRLFSeparator());
                BigText.AddText(BETFNAdvancedTextMgtLn.Text);
                HasLine := true;
            until BETFNAdvancedTextMgtLn.Next() = 0;

        BETFNBigTextDialog.AddBigText(BigText);
        if BETFNBigTextDialog.RunModal() = Action::OK then begin
            BETFNBigTextDialog.GetBigText(EditedBigText);
            SaveBigTextLines(EditedBigText);
        end;
    end;

    local procedure SaveBigTextLines(var BigTextParam: BigText)
    var
        BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln";
        TypeHelper: Codeunit "Type Helper";
        TextContent: Text;
        LineNo: Integer;
        LineBreakPosition: Integer;
        CRPosition: Integer;
        LFPosition: Integer;
        LineLength: Integer;
        SegmentLength: Integer;
        CR: Char;
        TextSegment: Text[250];
        LastWasLineBreak: Boolean;
    begin
        BETFNAdvancedTextMgtLn.SetRange("Advanced Text Mgt. No.", "Entry No.");
        if not BETFNAdvancedTextMgtLn.IsEmpty() then
            BETFNAdvancedTextMgtLn.DeleteAll();

        CR := 13;
        BigTextParam.GetSubText(TextContent, 1);
        while StrLen(TextContent) > 0 do begin
            CRPosition := StrPos(TextContent, Format(CR));
            LFPosition := StrPos(TextContent, TypeHelper.LFSeparator());
            if (CRPosition > 0) and ((LFPosition = 0) or (CRPosition < LFPosition)) then
                LineBreakPosition := CRPosition
            else
                LineBreakPosition := LFPosition;

            if LineBreakPosition = 0 then
                LineLength := StrLen(TextContent)
            else
                LineLength := LineBreakPosition - 1;

            if LineLength = 0 then
                InsertAdvancedTextLine(BETFNAdvancedTextMgtLn, LineNo, '')
            else
                while LineLength > 0 do begin
                    SegmentLength := LineLength;
                    if SegmentLength > MaxStrLen(BETFNAdvancedTextMgtLn.Text) then
                        SegmentLength := MaxStrLen(BETFNAdvancedTextMgtLn.Text);
#pragma warning disable AA0139
                    TextSegment := CopyStr(TextContent, 1, SegmentLength);
#pragma warning restore AA0139
                    InsertAdvancedTextLine(BETFNAdvancedTextMgtLn, LineNo, TextSegment);
                    TextContent := DelStr(TextContent, 1, SegmentLength);
                    LineLength -= SegmentLength;
                end;

            if LineBreakPosition = 0 then
                Clear(TextContent)
            else begin
                if StrPos(TextContent, Format(CR)) = 1 then begin
                    TextContent := DelStr(TextContent, 1, 1);
                    if StrPos(TextContent, TypeHelper.LFSeparator()) = 1 then
                        TextContent := DelStr(TextContent, 1, 1);
                end else
                    TextContent := DelStr(TextContent, 1, 1);
                LastWasLineBreak := StrLen(TextContent) = 0;
            end;
        end;

        if LastWasLineBreak then
            InsertAdvancedTextLine(BETFNAdvancedTextMgtLn, LineNo, '');
    end;

    local procedure InsertAdvancedTextLine(var BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln"; var LineNo: Integer; TextParam: Text[250])
    begin
        LineNo += 10000;
        BETFNAdvancedTextMgtLn.Init();
        BETFNAdvancedTextMgtLn."Advanced Text Mgt. No." := "Entry No.";
        BETFNAdvancedTextMgtLn."Line No." := LineNo;
        BETFNAdvancedTextMgtLn.Text := TextParam;
        BETFNAdvancedTextMgtLn.Insert(true);
    end;

    /// <summary>
    /// Set Source.
    /// </summary>
    /// <param name="SourceArrayParam">array[4, 3] of Text.</param>
    /// <param name="TableNoParam">Integer.</param>
    procedure SetSource(SourceArrayParam: array[4, 3] of Text; TableNoParam: Integer)
    var
        i: Integer;
    begin
        for i := 1 to ArrayLen(SourceArrayParam) do
            case i of
                1:
                    begin
                        "Source Field 1 Name" := SourceArrayParam[i] [1];
                        "Source Field 1 Caption" := SourceArrayParam[i] [2];
                        "Source Field 1" := SourceArrayParam[i] [3];
                    end;
                2:
                    begin
                        "Source Field 2 Name" := SourceArrayParam[i] [1];
                        "Source Field 2 Caption" := SourceArrayParam[i] [2];
                        "Source Field 2" := SourceArrayParam[i] [3];
                    end;
                3:
                    begin
                        "Source Field 3 Name" := SourceArrayParam[i] [1];
                        "Source Field 3 Caption" := SourceArrayParam[i] [2];
                        "Source Field 3" := SourceArrayParam[i] [3];
                    end;
                4:
                    begin
                        "Source Field 4 Name" := SourceArrayParam[i] [1];
                        "Source Field 4 Caption" := SourceArrayParam[i] [2];
                        "Source Field 4" := SourceArrayParam[i] [3];
                    end;
            end;

        "Source Table" := TableNoParam;
    end;

    /// <summary>
    /// Validate Text Category Code
    /// </summary>
    /// <param name="SourceTableNoParam"></param>
    /// <param name="TextCategoryCodeParam"></param>
    /// <param name="SectionTypeParam"></param>
    procedure ValidateTextCategoryCode(SourceTableNoParam: Integer; TextCategoryCodeParam: Code[10]; SectionTypeParam: Integer)
    var
        BETFNAdvTxtMgtTabCat: Record "BET FN Adv Txt Mgt Tab Cat";
    begin
        BETFNAdvTxtMgtTabCat.Reset();
        BETFNAdvTxtMgtTabCat.SetRange("Source Table", SourceTableNoParam);
        BETFNAdvTxtMgtTabCat.SetRange("Category Code", TextCategoryCodeParam);
        if SectionTypeParam >= 0 then
            BETFNAdvTxtMgtTabCat.SetRange("Section Type", SectionTypeParam);

        if BETFNAdvTxtMgtTabCat.FindFirst() then begin
            //Verkauf
            "Sales Quote" := BETFNAdvTxtMgtTabCat."Sales Quote";
            "Sales Invoice" := BETFNAdvTxtMgtTabCat."Sales Invoice";
            "Sales Order" := BETFNAdvTxtMgtTabCat."Sales Order";
            "Sales Credit Memo" := BETFNAdvTxtMgtTabCat."Sales Credit Memo";
            "Sales Blanket Order" := BETFNAdvTxtMgtTabCat."Sales Blanket Order";
            "Sales Return Order" := BETFNAdvTxtMgtTabCat."Sales Return Order";
            "Prepmt. Sales Invoice" := BETFNAdvTxtMgtTabCat."Prepmt. Sales Invoice";
            "Prepmt. Sales Credit Memo" := BETFNAdvTxtMgtTabCat."Prepmt. Sales Credit Memo";

            //Einkauf
            "Purchase Quote" := BETFNAdvTxtMgtTabCat."Purchase Quote";
            "Purchase Invoice" := BETFNAdvTxtMgtTabCat."Purchase Invoice";
            "Purchase Order" := BETFNAdvTxtMgtTabCat."Purchase Order";
            "Purchase Credit Memo" := BETFNAdvTxtMgtTabCat."Purchase Credit Memo";
            "Purchase Blanket Order" := BETFNAdvTxtMgtTabCat."Purchase Blanket Order";
            "Purchase Return Order" := BETFNAdvTxtMgtTabCat."Purchase Return Order";
            "Prepmt. Purchase Invoice" := BETFNAdvTxtMgtTabCat."Prepmt. Purchase Invoice";
            "Prepmt. Purchase Credit Memo" := BETFNAdvTxtMgtTabCat."Prepmt. Purchase Credit Memo";

            //Service
            Reminder := BETFNAdvTxtMgtTabCat.Reminder;
            "Delivery Reminder" := BETFNAdvTxtMgtTabCat."Delivery Reminder";
            "Finance Charge Memo" := BETFNAdvTxtMgtTabCat."Finance Charge Memo";
            "Service Order" := BETFNAdvTxtMgtTabCat."Service Order";
            "Service Quote" := BETFNAdvTxtMgtTabCat."Service Quote";
            "Service Invoice" := BETFNAdvTxtMgtTabCat."Service Invoice";
            "Service Credit Memo" := BETFNAdvTxtMgtTabCat."Service Credit Memo";

            "Section Type" := BETFNAdvTxtMgtTabCat."Section Type";
            "Opt. Description" := BETFNAdvTxtMgtTabCat.Description;
        end;
    end;
}

