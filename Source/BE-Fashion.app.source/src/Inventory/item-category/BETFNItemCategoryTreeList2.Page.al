/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5407627 "BET FN Item CategoryTree List2"
{
    //   - Page arbeitet auf temp. Item Category
    //   - Die Ebenen Division, Main Waregroup und Item Category werden zusammen gemappt und einem lfd. Code wg. Absicherung gleicher PK
    //   - Konkreter Datensatz ist identifizierbar über Indentation (D = 0, MW = 1, IC = 2) und Parent Category (Code in der jew. Tabelle)
    //   - Darstellung erfolgt nur über eine globale Variable Description_G

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Goods Hierarchy';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "Item Category";
    SourceTableTemporary = true;
    SourceTableView = sorting("Presentation Order");
    Extensible = true;
    Permissions = tabledata "BET FN Division" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Main Waregroup" = r,
                      tabledata "Item Category" = r;

    layout
    {
        area(Content)
        {
            group(Search)
            {
                Caption = 'Search';
                field(SearchCol; Search_G)
                {
                    ToolTip = 'Specifies the Search Value.';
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
                    ToolTip = 'Specifies the Default VAT Business Posting Group (Price).';
                    Visible = false;
                }
                field("Retail Con. Def. Gen. P. P. G"; Rec."BET FN Rtl Con Def Gen Prod PG")
                {
                    ToolTip = 'Specifies the Retail Consignment Default Gen. Prod. Posting Group.';
                    Style = Strong;
                    StyleExpr = true;
                    Visible = false;
                }
                field("Retail Con. Def. Inv. Post. G."; Rec."BET FN Rtl Con Def Inv Prod PG")
                {
                    ToolTip = 'Specifies the Retail Consignment Def. Inventory Posting Group.';
                    Style = Strong;
                    StyleExpr = true;
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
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
        area(Processing)
        {
            action(ShowCard)
            {
                Caption = 'Show Card';
                ToolTip = 'Show Card';
                Image = Card;

                trigger OnAction()
                begin
                    ShowCard_FN();
                end;
            }
            action(Prev)
            {
                Caption = 'Previous';
                ToolTip = 'Previous';
                Enabled = SearchActive_G;
                Image = PreviousRecord;

                trigger OnAction()
                begin
                    SearchPrev();
                end;
            }
            action(Next)
            {
                Caption = 'Next';
                ToolTip = 'Next';
                Enabled = SearchActive_G;
                Image = NextRecord;

                trigger OnAction()
                begin
                    SearchNext();
                end;
            }
            action(Rebuilt)
            {
                Caption = 'Rebuilt Tree';
                ToolTip = 'Rebuilt Tree';
                Image = Hierarchy;

                trigger OnAction()
                begin
                    BuiltTree();
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            group(Artikelkategorie)
            {
                Caption = 'Item Category';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Item Category Group';
                ObsoleteTag = '24.0';
#pragma warning disable AW0014
                Visible = false;
#pragma warning restore AW0014
                Enabled = false;
                action("&Dimensions")
                {
                    Caption = 'Dimensions';
                    ToolTip = 'Dimensions';
                    Image = Dimensions;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Dimensions2';
                    ObsoleteTag = '24.0';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "Default Dimensions";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                }
                action("&Properties")
                {
                    Caption = 'Properties';
                    ToolTip = 'Properties';
                    Image = DimensionSets;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Properties2';
                    ObsoleteTag = '24.0';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
                }
                action("Size Runs")
                {
                    Caption = 'Size Runs';
                    ToolTip = 'Size Runs';
                    Image = ShowMatrix;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Size Runs2';
                    ObsoleteTag = '24.0';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = field(Code);
                }
                action(Vendors)
                {
                    Caption = 'Vendors';
                    ToolTip = 'Vendors';
                    Image = Shipment;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Vendors2';
                    ObsoleteTag = '24.0';
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN Item Category Vendor";
                    RunPageLink = "Item Category Code" = field(Code);
                    RunPageView = sorting("Item Category Code", "Vendor No.");
                }
            }
            group("Item Category Group")
            {
                Caption = 'Item Category';
                action("&Dimensions2")
                {
                    Caption = 'Dimensions';
                    ToolTip = 'Dimensions.';
                    Enabled = IsItemCatetory;
                    Image = Dimensions;
                    RunObject = page "Default Dimensions";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    Visible = false;
                }
                action("&Properties2")
                {
                    Caption = 'Properties';
                    ToolTip = 'Properties.';
                    Enabled = IsItemCatetory;
                    Image = DimensionSets;
                    RunObject = page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(5722),
                                  "No." = field(Code);
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
                }
                action("Size Runs2")
                {
                    Caption = 'Size Runs';
                    ToolTip = 'Size Runs.';
                    Enabled = IsItemCatetory;
                    Image = ShowMatrix;
                    RunObject = page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = field(Code);
                }
                action(Vendors2)
                {
                    Caption = 'Vendors';
                    ToolTip = 'Vendors.';
                    Enabled = IsItemCatetory;
                    Image = Shipment;
                    RunObject = page "BET FN Item Category Vendor";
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
                    Caption = 'NOS Correction Factor';
                    ToolTip = 'NOS Correction Factor';
                    Enabled = IsItemCatetory;
                    Image = ViewDetails;
                    RunObject = page "BET FN NOS Correction Factor";
                    RunPageLink = Division = field(Code);
                    RunPageView = sorting(Division, "Main Waregroup", "Item Category Code", "Item No.");
                }
                action("NOS &Default Quantities")
                {
                    Caption = 'NOS Default Quantities';
                    ToolTip = 'NOS Default Quantities';
                    Enabled = IsItemCatetory;
                    Image = ViewDescription;
                    RunObject = page "BET FN NOS Sales Ent To Rplnsh";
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
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Actions have been obsoleted';
                    ObsoleteTag = '24.0';
                }
                actionref(Vendors_Promoted; Vendors)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Actions have been obsoleted';
                    ObsoleteTag = '24.0';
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
        IsItemCatetory: Boolean;
        SearchActive_G: Boolean;
        CalledFromCode_G: Code[20];
        CalledFromIndent_G: Integer;
        Description_G: Text;
        Search_G: Text;
        StyleTxt: Text;

    /// <summary>
    /// Creates Waregroup Tree
    /// </summary>
    local procedure BuiltTree()
    var
        BETFNDivision: Record "BET FN Division";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        ItemCategory: Record "Item Category";
        JumpToCode: Code[20];
        Sort: Code[10];
    begin
        if not Rec.IsEmpty() then
            Rec.DeleteAll();

        BETFNFashionSetup.Get();

        BETFNDivision.Reset();
        BETFNDivision.FindSet();
        repeat
            InsertNode(BETFNDivision.Code, BETFNDivision.Description, 0, Sort);
            BETFNMainWaregroup.Reset();
            BETFNMainWaregroup.SetCurrentKey(Division);
            BETFNMainWaregroup.SetRange(Division, BETFNDivision.Code);
            if (BETFNMainWaregroup.FindSet()) or
               (not BETFNFashionSetup."Main Waregroups used")
            then
                repeat
                    if BETFNFashionSetup."Main Waregroups used" then
                        InsertNode(BETFNMainWaregroup.Code, BETFNMainWaregroup.Description, 1, Sort);

                    ItemCategory.Reset();
                    ItemCategory.SetCurrentKey("BET FN Division", "BET FN Main Waregroup");
                    if BETFNFashionSetup."Main Waregroups used" then begin
                        ItemCategory.SetRange("BET FN Division", BETFNMainWaregroup.Division);
                        ItemCategory.SetRange("BET FN Main Waregroup", BETFNMainWaregroup.Code);
                    end else
                        ItemCategory.SetRange("BET FN Division", BETFNDivision.Code);

                    if ItemCategory.FindSet() then
                        repeat
                            InsertNode(CopyStr(ItemCategory.Code, 1, 10), ItemCategory.Description, 2, Sort);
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

    local procedure InsertNode(Code_P: Code[10]; Desc_P: Text; Indentation_P: Integer; var Sort_P: Code[10])
    begin
        if Sort_P = '' then
            Sort_P := '0001'
        else
            Sort_P := IncStr(Sort_P);

        Rec.Init();
        Rec.Code := Sort_P;
        Rec."Parent Category" := Code_P;
        //"Parent Category" := Parent_P;
        Rec.Description := CopyStr(Desc_P, 1, MaxStrLen(Rec.Description));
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

    /// <summary>
    /// SetExtRecord.
    /// </summary>
    /// <param name="RecRelatedVariant">Variant.</param>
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
        Found_L: Boolean;
        Curr_L: Code[20];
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
        Found_L: Boolean;
        Curr_L: Code[20];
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

