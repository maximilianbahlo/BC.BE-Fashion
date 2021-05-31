/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407546 "BET FN WS Category"
{

    Caption = 'Webshop Category';
    DrillDownPageID = "BET FN WS Categories";
    LookupPageID = "BET FN WS Categories";

    fields
    {
        field(1; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(2; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;

            trigger OnValidate()
            begin
                TestField("Webshop Channel Code");
            end;
        }
        field(3; "Parent Category Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Category Code';
            TableRelation = "BET FN WS Category".Code WHERE("Webshop Channel Code" = FIELD("Webshop Channel Code"));

            trigger OnValidate()
            var
                WebshopCategory_LT: Record "BET FN WS Category";
            begin
                if "Parent Category Code" <> '' then begin
                    if "Parent Category Code" = Code then
                        FieldError("Parent Category Code");

                    WebshopCategory_LT.Get("Webshop Channel Code", "Parent Category Code");
                    if WebshopCategory_LT."Parent Category Code" = Code then
                        FieldError(Code);
                end;
            end;
        }
        field(6; Active; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
        }
        field(7; Path; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Path';
            Editable = false;
        }
        field(8; Level; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Level';
        }
        field(9; "Lowest Level"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Lowest Level';
        }
        field(10; Hidden; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Hidden';
        }
        field(14; "Show Code"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Show Code';
        }
        field(18; "Assignment Count"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN WS Category Assigned" WHERE("Webshop Category Code" = FIELD(Code),
                                                                   "Webshop Channel Code" = FIELD("Webshop Channel Code")));
            Caption = 'Assignment Count';
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
        }
        field(19; Description; Text[50])
        {

            CalcFormula = Lookup("BET FN Table Translation".Text WHERE("Table ID" = CONST(5407546),
                                                                 Code = FIELD("Webshop Channel Code"),
                                                                 "Code 2" = FIELD(Code),
                                                                 "Line Type" = CONST("Table ID"),
                                                                 "Field No." = CONST(19)));
            Caption = 'Description';
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Meta Title"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Meta Title';
        }
        field(21; "Meta Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Meta Description';
        }
        field(22; "Meta Tags"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Meta Tags';
        }
        field(23; "Sorting Key"; Code[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Sorting Key';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Webshop Channel Code", "Code")
        {
            Clustered = true;
        }
        key(Key2; "Webshop Channel Code", "Parent Category Code")
        {
        }
        key(Key3; "Sorting Key")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        WebshopCategory_LT: Record "BET FN WS Category";
        WebshopCategoryAssigned_LT: Record "BET FN WS Category Assigned";
        WebshopCategoryAssignedNewMain_LT: Record "BET FN WS Category Assigned";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
        XWithYFoundErr: Label '%1 with %2 %3 found.', Comment = '%1, %2, %3';
        WebshopCategoryStillInUseQst: Label 'Webshop category ''%1'' is still in use.', Comment = '%1';
        DeleteAnywayQst: Label 'Delete anyway?';
    begin
        WebshopCategory_LT.Reset();
        WebshopCategory_LT.SetCurrentKey("Webshop Channel Code", "Parent Category Code");
        WebshopCategory_LT.SetRange("Webshop Channel Code", "Webshop Channel Code");
        WebshopCategory_LT.SetRange("Parent Category Code", Code);
        if not WebshopCategory_LT.IsEmpty() then
            Error(XWithYFoundErr, TableCaption(), FieldCaption("Parent Category Code"), Code);

        WebshopCategoryAssigned_LT.Reset();
        WebshopCategoryAssigned_LT.SetRange("Webshop Category Code", Code);
        WebshopCategoryAssigned_LT.SetRange("Webshop Channel Code", "Webshop Channel Code");

        if not WebshopCategoryAssigned_LT.IsEmpty() then begin

            if not Confirm(WebshopCategoryStillInUseQst + DeleteAnywayQst, false, Code) then
                Error(WebshopCategoryStillInUseQst, Code);

            WebshopCategoryAssigned_LT.FindSet(true, false);
            repeat
                if WebshopCategoryAssigned_LT."Main Category" then begin
                    WebshopCategoryAssignedNewMain_LT.Reset();
                    WebshopCategoryAssignedNewMain_LT.SetRange("Item No.", WebshopCategoryAssigned_LT."Item No.");
                    WebshopCategoryAssignedNewMain_LT.SetRange("Webshop Channel Code", WebshopCategoryAssigned_LT."Webshop Channel Code");
                    WebshopCategoryAssignedNewMain_LT.SetFilter("Webshop Category Code", '<>%1', WebshopCategoryAssigned_LT."Webshop Category Code");
                    if WebshopCategoryAssignedNewMain_LT.FindFirst() then begin
                        WebshopCategoryAssignedNewMain_LT."Main Category" := true;
                        WebshopCategoryAssignedNewMain_LT.Modify();
                    end;
                end;

                WebshopCategoryAssigned_LT.Delete();
            until WebshopCategoryAssigned_LT.Next() = 0;
        end;

        WebshopTextMgt_LC.DeleteWebshopDescriptions(Database::"BET FN WS Category",
                                                    "Webshop Channel Code",
                                                    Code,
                                                    '',
                                                    ''
                                                    );

        SetLowestLevel("Webshop Channel Code", Code, "Parent Category Code");
        WebshopMgt_GC.SetUpdateWebshopCategory("Webshop Channel Code", Code);
    end;

    trigger OnInsert()
    begin
        TestField("Webshop Channel Code");
        SetPathAndLevel(Rec);
        WebshopMgt_GC.SetUpdateWebshopCategory("Webshop Channel Code", Code);
    end;

    trigger OnModify()
    begin
        SetPathAndLevel(Rec);
        WebshopMgt_GC.SetUpdateWebshopCategory("Webshop Channel Code", Code);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        WebshopMgt_GC: Codeunit "BET FN WS Mgt";

    procedure SetPathAndLevel(var WebshopCategory_PT: Record "BET FN WS Category")
    var
        WebshopCategory_LT: Record "BET FN WS Category";
        TextBuffer_L: Text[100];
        Index_L: Integer;
    begin
        WebshopCategory_PT.Path := '';
        WebshopCategory_PT.Level := 0;

        WebshopCategory_LT := WebshopCategory_PT;

        repeat
            WebshopCategory_PT.Path := WebshopCategory_LT.Code + '\' + WebshopCategory_PT.Path;
            WebshopCategory_PT.Level := WebshopCategory_PT.Level + 1;

            if WebshopCategory_LT."Parent Category Code" <> '' then
                WebshopCategory_LT.Get(WebshopCategory_LT."Webshop Channel Code", WebshopCategory_LT."Parent Category Code")
            else
                Clear(WebshopCategory_LT);
        until WebshopCategory_LT.Code = '';

        if WebshopCategory_PT."Parent Category Code" <> '' then begin
            WebshopCategory_LT.Get(WebshopCategory_PT."Webshop Channel Code", WebshopCategory_PT."Parent Category Code");
            if WebshopCategory_LT."Lowest Level" then begin
                WebshopCategory_LT."Lowest Level" := false;
                WebshopCategory_LT.Modify();
            end;
        end;

        WebshopCategory_LT.Reset();
        WebshopCategory_LT.SetCurrentKey("Webshop Channel Code", "Parent Category Code");
        WebshopCategory_LT.SetRange("Webshop Channel Code", WebshopCategory_PT."Webshop Channel Code");
        WebshopCategory_LT.SetRange("Parent Category Code", WebshopCategory_PT.Code);
        WebshopCategory_PT."Lowest Level" := WebshopCategory_LT.IsEmpty();

        TextBuffer_L := WebshopCategory_PT.Path;
        WebshopCategory_PT."Sorting Key" := WebshopCategory_PT."Webshop Channel Code";
        repeat
            WebshopCategory_PT."Sorting Key" := WebshopCategory_PT."Sorting Key" + CopyStr(TextBuffer_L, 1, StrPos(TextBuffer_L, '\') - 1);
            TextBuffer_L := CopyStr(TextBuffer_L, StrPos(TextBuffer_L, '\') + 1);
        until StrPos(CopyStr(TextBuffer_L, 1, StrLen(WebshopCategory_PT.Path) - 1), '\') = 0;

        WebshopCategory_PT."Show Code" := '';
        if WebshopCategory_PT.Level < 2 then
            WebshopCategory_PT."Show Code" := WebshopCategory_PT.Code
        else
            for Index_L := 1 to WebshopCategory_PT.Level - 1 do
                WebshopCategory_PT."Show Code" := WebshopCategory_PT."Show Code" + '- ';
        if WebshopCategory_PT.Level <> 1 then
            WebshopCategory_PT."Show Code" := WebshopCategory_PT."Show Code" + WebshopCategory_PT.Code;
    end;

    procedure GetCategoryDescriptionPath(WebshopCategory_PT: Record "BET FN WS Category"): Text[1024]
    var
        TableTranslation_LT: Record "BET FN Table Translation";
        WebshopCategory_LT: Record "BET FN WS Category";
        Language_LC: Codeunit Language;
        UserLanguageCode_L: Code[10];
        Text_L: Text[1024];
        TextLbl: Label '%1\%2', Comment = '%1, %2';
        UserLanguageCodeCannotBeEmptyErr: Label 'UserLanguageCode cannot be empty.';
    begin
        // Pfad aus Kategoriebeschreibungen zusammenstellen
        if WebshopCategory_PT.Code = '' then
            exit('');

        UserLanguageCode_L := Language_LC.GetUserLanguageCode();

        if (UserLanguageCode_L = '') then
            Error(UserLanguageCodeCannotBeEmptyErr);

        WebshopCategory_LT := WebshopCategory_PT;

        repeat
            Clear(TableTranslation_LT);

            TableTranslation_LT.Reset();
            TableTranslation_LT.SetRange("Table ID", Database::"BET FN WS Category");
            TableTranslation_LT.SetRange(Code, WebshopCategory_LT."Webshop Channel Code");
            TableTranslation_LT.SetRange("Code 2", WebshopCategory_LT.Code);
            TableTranslation_LT.SetRange("Language Code", UserLanguageCode_L);
            TableTranslation_LT.SetRange("Line Type", TableTranslation_LT."Line Type"::"Table ID");
            TableTranslation_LT.SetRange("Field No.", WebshopCategory_LT.FieldNo(Description));

            if TableTranslation_LT.FindFirst() then;

            Text_L := StrSubstNo(TextLbl, TableTranslation_LT.Text, Text_L);

            if WebshopCategory_LT."Parent Category Code" <> '' then
                WebshopCategory_LT.Get(WebshopCategory_LT."Webshop Channel Code", WebshopCategory_LT."Parent Category Code")
            else
                Clear(WebshopCategory_LT);

        until WebshopCategory_LT.Code = '';

        Text_L := StrSubstNo(TextLbl, WebshopCategory_PT."Webshop Channel Code", Text_L);

        exit(Text_L);
    end;

    procedure SetLowestLevel(WebshopChannelCode_P: Code[10]; WebshopCategoryCode_P: Code[20]; ParentCategoryCode_P: Code[20])
    var
        WebshopCategory_LT: Record "BET FN WS Category";
    begin
        WebshopCategory_LT.Reset();
        WebshopCategory_LT.SetCurrentKey("Webshop Channel Code", Code, "Parent Category Code");
        WebshopCategory_LT.SetRange("Webshop Channel Code", WebshopChannelCode_P);
        WebshopCategory_LT.SetFilter(Code, '<>%1', WebshopCategoryCode_P);
        WebshopCategory_LT.SetRange("Parent Category Code", ParentCategoryCode_P);
        if WebshopCategory_LT.IsEmpty then begin
            WebshopCategory_LT.LockTable();
            WebshopCategory_LT.Get(WebshopChannelCode_P, ParentCategoryCode_P);
            WebshopCategory_LT."Lowest Level" := true;
            WebshopCategory_LT.Modify(true);
        end;
    end;
}

