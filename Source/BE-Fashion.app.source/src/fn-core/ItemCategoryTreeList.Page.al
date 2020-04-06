page 5079242 "Item Category Tree List"
{
    // BEDAV DAN 01.03.2017 erstellt #885
    //   - Page arbeitet auf temp. Item Category
    //   - Die Ebenen Division, Main Waregroup und Item Category werden zusammen gemappt und einem lfd. Code wg. Absicherung gleicher PK
    //   - Konkreter Datensatz ist identifizierbar über Indentation (D = 0, MW = 1, IC = 2) und Parent Category (Code in der jew. Tabelle)
    //   - Darstellung erfolgt nur über eine globale Variable Description_G

    Caption = 'Goods Hierarchy';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    RefreshOnActivate = true;
    SourceTable = "Item Category";
    SourceTableTemporary = true;
    SourceTableView = SORTING("Presentation Order");

    layout
    {
        area(content)
        {
            group(Search)
            {
                Caption = 'Search';
                field(SearchCol; Search_G)
                {
                    Caption = 'Search for';

                    trigger OnValidate()
                    begin
                        SearchActive_G := Search_G <> '';
                        CurrPage.Update(false);
                    end;
                }
            }
            repeater(Control5079206)
            {
                IndentationColumn = Indentation;
                ShowAsTree = true;
                ShowCaption = false;
                field(Description; Description_G)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Description';
                    Editable = false;
                    Enabled = false;
                    StyleExpr = StyleTxt;
                    ToolTip = 'Specifies a description of the item category.';
                }
                field("Def. VAT Bus. PostingGr.(Pr.)"; "Def. VAT Bus. PostingGr.(Pr.)")
                {
                    Visible = false;
                }
                field("Retail Con. Def. Gen. P. P. G"; "Retail Con. Def. Gen. P. P. G")
                {
                    Style = Strong;
                    StyleExpr = TRUE;
                    Visible = false;
                }
                field("Retail Con. Def. Inv. Post. G."; "Retail Con. Def. Inv. Post. G.")
                {
                    Style = Strong;
                    StyleExpr = TRUE;
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            part(ItemAttributesFactbox; "Item Attributes Factbox")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Attributes';
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ShowCard)
            {
                Caption = 'Show Card';
                Image = Card;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    ShowCard_FN();
                end;
            }
            action(Prev)
            {
                Caption = 'Privious';
                Enabled = SearchActive_G;
                Image = PreviousRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    SearchPrev();
                end;
            }
            action(Next)
            {
                Caption = 'Next';
                Enabled = SearchActive_G;
                Image = NextRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    SearchNext();
                end;
            }
            action(Rebuilt)
            {
                Caption = 'Rebuilt Tree';
                Image = Hierarchy;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    BuiltTree();
                    CurrPage.Update(false);
                end;
            }
        }
        area(navigation)
        {
            group(Artikelkategorie)
            {
                Caption = 'Artikelkategorie';
                action("&Dimensions")
                {
                    Caption = '&Dimensions';
                    Enabled = IsItemCatetory;
                    Image = Dimensions;
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = CONST(5722),
                                  "No." = FIELD(Code);
                    Visible = false;
                }
                action("&Properties")
                {
                    Caption = '&Properties';
                    Enabled = IsItemCatetory;
                    Image = DimensionSets;
                    RunObject = Page "Fashion Default Dimensions";
                    RunPageLink = "Table ID" = CONST(5722),
                                  "No." = FIELD(Code);
                    RunPageView = SORTING("Table ID", "No.", "Dimension Code");
                }
                action("Size Runs")
                {
                    Caption = 'Size Runs';
                    Enabled = IsItemCatetory;
                    Image = ShowMatrix;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Item Category Size Runs";
                    RunPageLink = "Item Category Code" = FIELD(Code);
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    Enabled = IsItemCatetory;
                    Image = Shipment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Item Category Vendor";
                    RunPageLink = "Item Category Code" = FIELD(Code);
                    RunPageView = SORTING("Item Category Code", "Vendor No.");
                }
            }
            group(NOS)
            {
                Caption = 'NOS';
                Image = View;
                action("NOS &Correction Factor")
                {
                    Caption = 'NOS &Correction Factor';
                    Enabled = IsItemCatetory;
                    Image = ViewDetails;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "NOS Correction Factor";
                    RunPageLink = Division = FIELD(Code);
                    RunPageView = SORTING(Division, "Main Waregroup", "Item Category Code", "Item No.");
                }
                action("NOS &Default Quantities")
                {
                    Caption = 'NOS &Default Quantities';
                    Enabled = IsItemCatetory;
                    Image = ViewDescription;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "NOS Sales Entry to Replenish";
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        Description_G := "Parent Category" + ' - ' + Description;
        StyleTxt := GetStyleText_FN();
        IsItemCatetory := Indentation = 2;

        if IsItemCatetory then
            CurrPage.ItemAttributesFactbox.Page.LoadCategoryAttributesData("Parent Category")
        else
            CurrPage.ItemAttributesFactbox.Page.LoadCategoryAttributesData('');
    end;

    trigger OnAfterGetRecord()
    begin
        Description_G := "Parent Category" + ' - ' + Description;

        StyleTxt := GetStyleText_FN();
        IsItemCatetory := Indentation = 2;
    end;

    trigger OnOpenPage()
    begin
        BuiltTree();
    end;

    var
        StyleTxt: Text;
        IsItemCatetory: Boolean;
        Description_G: Text;
        CalledFromIndent_G: Integer;
        CalledFromCode_G: Code[20];
        Search_G: Text;
        SearchActive_G: Boolean;

    local procedure BuiltTree()
    var
        Division_LT: Record Division;
        MainWaregroup_LT: Record "Main Waregroup";
        ItemCategory_LT: Record "Item Category";
        Sort_L: Code[20];
        JumpToCode_L: Code[20];
    begin
        if not IsEmpty() then
            DeleteAll();

        Division_LT.Reset();
        Division_LT.FindSet();
        repeat
            InsertNode(Division_LT.Code, Division_LT.Description, '', 0, Sort_L);
            MainWaregroup_LT.Reset();
            MainWaregroup_LT.SetCurrentKey(Division);
            MainWaregroup_LT.SetRange(Division, Division_LT.Code);
            if MainWaregroup_LT.FindSet() then
                repeat
                    InsertNode(MainWaregroup_LT.Code, MainWaregroup_LT.Description, Division_LT.Code, 1, Sort_L);
                    ItemCategory_LT.Reset();
                    ItemCategory_LT.SetCurrentKey(Division, "Main Waregroup");
                    ItemCategory_LT.SetRange(Division, MainWaregroup_LT.Division);
                    ItemCategory_LT.SetRange("Main Waregroup", MainWaregroup_LT.Code);
                    if ItemCategory_LT.FindSet() then
                        repeat
                            InsertNode(ItemCategory_LT.Code, ItemCategory_LT.Description, MainWaregroup_LT.Code, 2, Sort_L);
                        until ItemCategory_LT.Next() = 0;
                until MainWaregroup_LT.Next() = 0;
        until Division_LT.Next() = 0;

        if CalledFromCode_G <> '' then begin
            Reset();
            SetRange(Indentation, CalledFromIndent_G);
            SetRange("Parent Category", CalledFromCode_G);
            if FindFirst() then
                JumpToCode_L := Code;
        end;

        Reset();
        SetCurrentKey("Presentation Order");
        if JumpToCode_L <> '' then
            Get(JumpToCode_L)
        else
            if FindFirst() then;
    end;

    local procedure InsertNode(Code_P: Code[10]; Desc_P: Text; Parent_P: Code[10]; Indentation_P: Integer; var Sort_P: Code[10])
    begin
        if Sort_P = '' then
            Sort_P := '0001'
        else
            Sort_P := IncStr(Sort_P);

        Init();
        Code := Sort_P;
        "Parent Category" := Code_P;
        //"Parent Category" := Parent_P;
        Description := Desc_P;
        Indentation := Indentation_P;
        Evaluate("Presentation Order", Sort_P);
        Insert();
    end;

    local procedure GetStyleText_FN(): Text
    begin
        if CalledFromCode_G <> '' then
            if (Indentation = CalledFromIndent_G) and ("Parent Category" = CalledFromCode_G) then
                exit('Attention');

        if Search_G <> '' then
            if CompareSearchString() then
                exit('Favorable');

        case Indentation of
            0:
                exit('StrongAccent');
            1:
                exit('Strong');
            2:
                exit('');
        end;
    end;

    local procedure ShowCard_FN()
    var
        Division_LT: Record Division;
        MainWaregroup_LT: Record "Main Waregroup";
        ItemCategory_LT: Record "Item Category";
        PageManagement: Codeunit "Page Management";
    begin
        case Indentation of
            0:
                if Division_LT.Get("Parent Category") then
                    PageManagement.PageRun(Division_LT);
            1:
                if MainWaregroup_LT.Get("Parent Category") then
                    PageManagement.PageRun(MainWaregroup_LT);
            2:
                if ItemCategory_LT.Get("Parent Category") then
                    PageManagement.PageRun(ItemCategory_LT);
        end;
    end;

    [Scope('OnPrem')]
    procedure SetExtRecord(RecRelatedVariant: Variant)
    var
        DataTypeManagement: Codeunit "Data Type Management";
        RecordRef: RecordRef;
    begin
        if not DataTypeManagement.GetRecordRef(RecRelatedVariant, RecordRef) then
            exit;

        case RecordRef.Number() of
            Database::Division:
                CalledFromIndent_G := 0;
            Database::"Main Waregroup":
                CalledFromIndent_G := 1;
            Database::"Item Category":
                CalledFromIndent_G := 2;
        end;
        CalledFromCode_G := Format(RecordRef.Field(1));
    end;

    local procedure SearchNext()
    var
        Curr_L: Code[20];
        Found_L: Boolean;
    begin
        Curr_L := Code;
        repeat
            if Next() = 0 then
                FindFirst();
            Found_L := CompareSearchString();
        until (Curr_L = Code) or Found_L;
    end;

    local procedure SearchPrev()
    var
        Curr_L: Code[20];
        Found_L: Boolean;
    begin
        Curr_L := Code;
        repeat
            if Next(-1) = 0 then
                FindLast();
            Found_L := CompareSearchString();
        until (Curr_L = Code) or Found_L;
        if Found_L then begin
            Curr_L := Code;
            FindFirst();
            while Code <> Curr_L do
                Next();
        end;
    end;

    local procedure CompareSearchString(): Boolean
    begin
        exit(StrPos(UpperCase(Description), UpperCase(Search_G)) <> 0);
    end;
}

