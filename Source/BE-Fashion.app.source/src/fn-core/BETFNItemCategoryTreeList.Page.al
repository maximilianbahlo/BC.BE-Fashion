/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079242 "BET FN Item Category Tree List"
{
    // BEDAV DAN 01.03.2017 erstellt #885
    //   - Page arbeitet auf temp. Item Category
    //   - Die Ebenen Division, Main Waregroup und Item Category werden zusammen gemappt und einem lfd. Code wg. Absicherung gleicher PK
    //   - Konkreter Datensatz ist identifizierbar über Indentation (D = 0, MW = 1, IC = 2) und Parent Category (Code in der jew. Tabelle)
    //   - Darstellung erfolgt nur über eine globale Variable Description_G

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Goods Hierarchy';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    RefreshOnActivate = true;
    SourceTable = "Item Category";
    SourceTableTemporary = true;
    SourceTableView = sorting("Presentation Order");

    layout
    {
        area(content)
        {
            group(Search)
            {
                Caption = 'Search';
                field(SearchCol; Search_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Value.';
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
                IndentationColumn = Rec.Indentation;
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
                field("Def. VAT Bus. PostingGr.(Pr.)"; Rec."BET FN Def VAT Bus Post Gr Pr")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default VAT Business Posting Group (Price).';
                    Visible = false;
                }
                field("Retail Con. Def. Gen. P. P. G"; Rec."BET FN Rtl Con Def Gen Prod PG")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consignment Default Gen. Prod. Posting Group.';
                    Style = Strong;
                    StyleExpr = true;
                    Visible = false;
                }
                field("Retail Con. Def. Inv. Post. G."; Rec."BET FN Rtl Con Def Inv Prod PG")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consignment Def. Inventory Posting Group.';
                    Style = Strong;
                    StyleExpr = true;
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
                ApplicationArea = All;
                Caption = 'Show Card';
                Tooltip = 'Show Card';
                Image = Card;

                trigger OnAction()
                begin
                    ShowCard_FN();
                end;
            }
            action(Prev)
            {
                ApplicationArea = All;
                Caption = 'Previous';
                Tooltip = 'Previous';
                Enabled = SearchActive_G;
                Image = PreviousRecord;

                trigger OnAction()
                begin
                    SearchPrev();
                end;
            }
            action(Next)
            {
                ApplicationArea = All;
                Caption = 'Next';
                Tooltip = 'Next';
                Enabled = SearchActive_G;
                Image = NextRecord;

                trigger OnAction()
                begin
                    SearchNext();
                end;
            }
            action(Rebuilt)
            {
                ApplicationArea = All;
                Caption = 'Rebuilt Tree';
                Tooltip = 'Rebuilt Tree';
                Image = Hierarchy;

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
                Caption = 'Item Category';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Item Category Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("&Dimensions")
                {
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    Tooltip = 'Dimensions';
                    Image = Dimensions;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Dimensions2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                }
                action("&Properties")
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    Tooltip = 'Properties';
                    Image = DimensionSets;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Properties2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
                }
                action("Size Runs")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    Tooltip = 'Size Runs';
                    Image = ShowMatrix;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Size Runs2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = field(Code);
                }
                action(Vendors)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors';
                    Image = Shipment;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Vendors2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Item Category Vendor";
                    RunPageLink = "Item Category Code" = field(Code);
                    RunPageView = sorting("Item Category Code", "Vendor No.");
                }
            }
            group("Item Category Group")
            {
                Caption = 'Item Category';
                action("&Dimensions2")
                {
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    Tooltip = 'Dimensions.';
                    Enabled = IsItemCatetory;
                    Image = Dimensions;
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = FIELD(Code);
                    Visible = false;
                }
                action("&Properties2")
                {
                    ApplicationArea = All;
                    Caption = 'Properties';
                    Tooltip = 'Properties.';
                    Enabled = IsItemCatetory;
                    Image = DimensionSets;
                    RunObject = Page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
                }
                action("Size Runs2")
                {
                    ApplicationArea = All;
                    Caption = 'Size Runs';
                    Tooltip = 'Size Runs.';
                    Enabled = IsItemCatetory;
                    Image = ShowMatrix;
                    RunObject = Page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = field(Code);
                }
                action(Vendors2)
                {
                    ApplicationArea = All;
                    Caption = 'Vendors';
                    Tooltip = 'Vendors.';
                    Enabled = IsItemCatetory;
                    Image = Shipment;
                    RunObject = Page "BET FN Item Category Vendor";
                    RunPageLink = "Item Category Code" = field(Code);
                    RunPageView = sorting("Item Category Code", "Vendor No.");
                }
            }
            group(NOS)
            {
                Caption = 'NOS';
                Image = View;
                action("NOS &Correction Factor")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Correction Factor';
                    Tooltip = 'NOS Correction Factor';
                    Enabled = IsItemCatetory;
                    Image = ViewDetails;
                    RunObject = Page "BET FN NOS Correction Factor";
                    RunPageLink = Division = field(Code);
                    RunPageView = sorting(Division, "Main Waregroup", "Item Category Code", "Item No.");
                }
                action("NOS &Default Quantities")
                {
                    ApplicationArea = All;
                    Caption = 'NOS Default Quantities';
                    Tooltip = 'NOS Default Quantities';
                    Enabled = IsItemCatetory;
                    Image = ViewDescription;
                    RunObject = Page "BET FN NOS Sales Ent To Rplnsh";
                }
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref(ShowCard_Promoted; ShowCard)
                {
                }
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Prev_Promoted; Prev)
                {
                }
                actionref(Next_Promoted; Next)
                {
                }
                actionref(Rebuilt_Promoted; Rebuilt)
                {
                }
#pragma warning disable AL0432
                actionref("Size Runs_Promoted"; "Size Runs")
                {
                }
                actionref(Vendors_Promoted; Vendors)
                {
                }
#pragma warning restore AL0432
                actionref("NOS &Correction Factor_Promoted"; "NOS &Correction Factor")
                {
                }
                actionref("NOS &Default Quantities_Promoted"; "NOS &Default Quantities")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        Description_G := Rec."Parent Category" + ' - ' + Rec.Description;
        StyleTxt := GetStyleText_FN();
        IsItemCatetory := Rec.Indentation = 2;

        if IsItemCatetory then
            CurrPage.ItemAttributesFactbox.Page.LoadCategoryAttributesData(Rec."Parent Category")
        else
            CurrPage.ItemAttributesFactbox.Page.LoadCategoryAttributesData('');
    end;

    trigger OnAfterGetRecord()
    begin
        Description_G := Rec."Parent Category" + ' - ' + Rec.Description;

        StyleTxt := GetStyleText_FN();
        IsItemCatetory := Rec.Indentation = 2;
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

    /// <summary>
    /// Creates Waregroup Tree
    /// </summary>
    local procedure BuiltTree()
    var
        ItemCategory: Record "Item Category";
        BETFNDivision: Record "BET FN Division";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Sort: Code[20];
        JumpToCode: Code[20];
    begin
        if not Rec.IsEmpty() then
            Rec.DeleteAll();

        BETFNFashionSetup.Get();

        BETFNDivision.Reset();
        BETFNDivision.FindSet();
        repeat
            InsertNode(BETFNDivision.Code, BETFNDivision.Description, '', 0, Sort);
            BETFNMainWaregroup.Reset();
            BETFNMainWaregroup.SetCurrentKey(Division);
            BETFNMainWaregroup.SetRange(Division, BETFNDivision.Code);
            if (BETFNMainWaregroup.FindSet()) or
               (not BETFNFashionSetup."Main Waregroups used")
            then
                repeat
                    if BETFNFashionSetup."Main Waregroups used" then
                        InsertNode(BETFNMainWaregroup.Code, BETFNMainWaregroup.Description, BETFNDivision.Code, 1, Sort);

                    ItemCategory.Reset();
                    ItemCategory.SetCurrentKey("BET FN Division", "BET FN Main Waregroup");
                    if BETFNFashionSetup."Main Waregroups used" then begin
                        ItemCategory.SetRange("BET FN Division", BETFNMainWaregroup.Division);
                        ItemCategory.SetRange("BET FN Main Waregroup", BETFNMainWaregroup.Code);
                    end else
                        ItemCategory.SetRange("BET FN Division", BETFNDivision.Code);

                    if ItemCategory.FindSet() then
                        repeat
                            InsertNode(ItemCategory.Code, ItemCategory.Description, BETFNMainWaregroup.Code, 2, Sort);
                        until ItemCategory.Next() = 0;
                until BETFNMainWaregroup.Next() = 0;
        until BETFNDivision.Next() = 0;

        if CalledFromCode_G <> '' then begin
            Rec.Reset();
            Rec.SetRange(Indentation, CalledFromIndent_G);
            Rec.SetRange("Parent Category", CalledFromCode_G);
            if Rec.FindFirst() then
                JumpToCode := Rec.Code;
        end;

        Rec.Reset();
        Rec.SetCurrentKey("Presentation Order");
        if JumpToCode <> '' then
            Rec.Get(JumpToCode)
        else
            if Rec.FindFirst() then;
    end;

    local procedure InsertNode(Code_P: Code[10]; Desc_P: Text; Parent_P: Code[10]; Indentation_P: Integer; var Sort_P: Code[10])
    begin
        if Sort_P = '' then
            Sort_P := '0001'
        else
            Sort_P := IncStr(Sort_P);

        Rec.Init();
        Rec.Code := Sort_P;
        Rec."Parent Category" := Code_P;
        //"Parent Category" := Parent_P;
        Rec.Description := Desc_P;
        Rec.Indentation := Indentation_P;
        Evaluate(Rec."Presentation Order", Sort_P);
        Rec.Insert();
    end;

    local procedure GetStyleText_FN(): Text
    begin
        if CalledFromCode_G <> '' then
            if (Rec.Indentation = CalledFromIndent_G) and (Rec."Parent Category" = CalledFromCode_G) then
                exit('Attention');

        if Search_G <> '' then
            if CompareSearchString() then
                exit('Favorable');

        case Rec.Indentation of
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
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        ItemCategory_LT: Record "Item Category";
        PageManagement: Codeunit "Page Management";
    begin
        case Rec.Indentation of
            0:
                if Division_LT.Get(Rec."Parent Category") then
                    PageManagement.PageRun(Division_LT);
            1:
                if MainWaregroup_LT.Get(Rec."Parent Category") then
                    PageManagement.PageRun(MainWaregroup_LT);
            2:
                if ItemCategory_LT.Get(Rec."Parent Category") then
                    PageManagement.PageRun(ItemCategory_LT);
        end;
    end;

    procedure SetExtRecord(RecRelatedVariant: Variant)
    var
        DataTypeManagement: Codeunit "Data Type Management";
        RecordRef: RecordRef;
    begin
        if not DataTypeManagement.GetRecordRef(RecRelatedVariant, RecordRef) then
            exit;

        case RecordRef.Number() of
            Database::"BET FN Division":
                CalledFromIndent_G := 0;
            Database::"BET FN Main Waregroup":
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
        Curr_L := Rec.Code;
        repeat
            if Rec.Next() = 0 then
                Rec.FindFirst();
            Found_L := CompareSearchString();
        until (Curr_L = Rec.Code) or Found_L;
    end;

    local procedure SearchPrev()
    var
        Curr_L: Code[20];
        Found_L: Boolean;
    begin
        Curr_L := Rec.Code;
        repeat
            if Rec.Next(-1) = 0 then
                Rec.FindLast();
            Found_L := CompareSearchString();
        until (Curr_L = Rec.Code) or Found_L;
        if Found_L then begin
            Curr_L := Rec.Code;
            Rec.FindFirst();
            while Rec.Code <> Curr_L do
                Rec.Next();
        end;
    end;

    local procedure CompareSearchString(): Boolean
    begin
        exit(StrPos(UpperCase(Rec.Description), UpperCase(Search_G)) <> 0);
    end;
}

