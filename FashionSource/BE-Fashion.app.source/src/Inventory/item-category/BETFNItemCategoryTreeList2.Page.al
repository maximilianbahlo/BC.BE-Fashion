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

                        if SearchActive_G then begin
                            SearchNext();
                            if SearchFound_G then
                                SetCurrentRecord();
                        end else
                            SearchFound_G := false;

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
                    if SearchFound_G then
                        SetCurrentRecord();
                    CurrPage.Update(false);
                end;
            }
            action("Next")
            {
                Caption = 'Next';
                ToolTip = 'Next';
                Enabled = SearchActive_G;
                Image = NextRecord;

                trigger OnAction()
                begin
                    SearchNext();
                    if SearchFound_G then
                        SetCurrentRecord();
                    CurrPage.Update(false);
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
            group("Item Category Group")
            {
                Caption = 'Item Category';
                action("&Dimensions2")
                {
                    Caption = 'Dimensions';
                    ToolTip = 'Dimensions.';
                    Enabled = IsItemCategory;
                    Image = Dimensions;
                    RunObject = page "Default Dimensions";
                    RunPageLink = "Table ID" = const(Database::"Item Category"),
                                  "No." = field("Parent Category");
                    Visible = false;
                }
                action("&Properties2")
                {
                    Caption = 'Allowed Fashion Dimensions';
                    ToolTip = 'Allowed Fashion Dimensions for items in this category';
                    Enabled = IsItemCategory;
                    Image = DimensionSets;
                    RunObject = page "BET FN Fashion Default Dims";
                    RunPageLink = "Table ID" = const(Database::"Item Category"),
                                  "No." = field("Parent Category");
                    RunPageView = sorting("Table ID", "No.", "Dimension Code");
                    Visible = ManageFashionDimensionsOnItemCategory;
                }
                action("Size Runs2")
                {
                    Caption = 'Size Runs';
                    ToolTip = 'Size Runs.';
                    Enabled = IsItemCategory;
                    Image = ShowMatrix;
                    RunObject = page "BET FN Item Category Size Runs";
                    RunPageLink = "Item Category Code" = field("Parent Category");
                }
                action(Vendors2)
                {
                    Caption = 'Vendors';
                    ToolTip = 'Vendors.';
                    Enabled = IsItemCategory;
                    Image = Shipment;
                    RunObject = page "BET FN Item Category Vendor";
                    RunPageLink = "Item Category Code" = field("Parent Category");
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
                    Enabled = IsItemCategory;
                    Image = ViewDetails;
                    RunObject = page "BET FN NOS Correction Factor";
                    RunPageLink = Division = field("BET FN Division"),
                                  "Main Waregroup" = field("BET FN Main Waregroup"),
                                  "Item Category Code" = field("Parent Category");
                    RunPageView = sorting(Division, "Main Waregroup", "Item Category Code", "Item No.");
                }
                action("NOS &Default Quantities")
                {
                    Caption = 'NOS Default Quantities';
                    ToolTip = 'NOS Default Quantities';
                    Enabled = IsItemCategory;
                    Image = ViewDescription;
                    RunObject = page "BET FN NOS Sales Ent To Rplnsh";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47949 Pending removal - Not useful on item category (will be removed on version 30.4)';
                    ObsoleteTag = '27.4';
                    Visible = false;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(ShowCard_Promoted; ShowCard)
                {
                }
                actionref(Prev_Promoted; Prev)
                {
                }
                actionref(Next_Promoted; Next)
                {
                }
                actionref(Rebuilt_Promoted; Rebuilt)
                {
                }
                actionref("&Properties2_Promoted"; "&Properties2")
                {
                }
                actionref("Size Runs2_Promoted"; "Size Runs2")
                {
                }
                actionref(Vendors2_Promoted; Vendors2)
                {
                }
                actionref("NOS &Correction Factor_Promoted"; "NOS &Correction Factor")
                {
                }
#pragma warning disable AL0432
                actionref("NOS &Default Quantities_Promoted"; "NOS &Default Quantities")
#pragma warning restore AL0432
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47949 Pending removal - Not useful on item category (will be removed on version 30.4)';
                    ObsoleteTag = '27.4';
                    Visible = false;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        Description_G := Rec."Parent Category" + ' - ' + Rec.Description;
        StyleTxt := Format(GetStyleText_FN());
        IsItemCategory := IsItemCategoryNode();

        if IsItemCategory then
            CurrPage.ItemAttributesFactbox.Page.LoadCategoryAttributesData(Rec."Parent Category")
        else
            CurrPage.ItemAttributesFactbox.Page.LoadCategoryAttributesData('');
    end;

    trigger OnAfterGetRecord()
    begin
        Description_G := Rec."Parent Category" + ' - ' + Rec.Description;

        StyleTxt := Format(GetStyleText_FN());
        IsItemCategory := IsItemCategoryNode();
    end;

    trigger OnOpenPage()
    var
        BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";
    begin
        ManageFashionDimensionsOnItemCategory := BETFNFashionDimensionMgt.ManageFashionDimensionsOnItemCategory();
        BuiltTree();
    end;

    var
        IsItemCategory: Boolean;
        SearchActive_G: Boolean;
        CalledFromCode_G: Code[20];
        CalledFromIndent_G: Integer;
        Description_G: Text;
        Search_G: Text;
        SearchFound_G: Boolean;
        StyleTxt: Text;
        UseDivision_G: Boolean;
        UseMainWaregroup_G: Boolean;
        ManageFashionDimensionsOnItemCategory: Boolean;

    /// <summary>
    /// Creates Waregroup Tree
    /// </summary>
    local procedure BuiltTree()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        JumpToCode: Code[20];
        PresentationOrder: Code[10];
    begin
        if not Rec.IsEmpty() then
            Rec.DeleteAll();

        BETFNFashionSetup.Get();
        UseDivision_G := BETFNFashionSetup."Division used";
        UseMainWaregroup_G := BETFNFashionSetup."Main Waregroups used";

        if UseDivision_G then
            BuildTreeWithDivision(PresentationOrder)
        else
            BuildTreeWithoutDivision(PresentationOrder);

        JumpToCode := ResolveJumpToCode();

        Rec.Reset();
        Rec.SetCurrentKey("Presentation Order");
        if JumpToCode <> '' then
            Rec.Get(JumpToCode)
        else
            if Rec.FindFirst() then;
    end;

    local procedure BuildTreeWithDivision(var PresentationOrder: Code[10])
    var
        BETFNDivision: Record "BET FN Division";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        ItemCategory: Record "Item Category";
    begin
        BETFNDivision.Reset();
        BETFNDivision.FindSet();
        repeat
            InsertNode(BETFNDivision.Code, BETFNDivision.Description, 0, PresentationOrder);
            if UseMainWaregroup_G then begin
                BETFNMainWaregroup.Reset();
                BETFNMainWaregroup.SetCurrentKey(Division);
                BETFNMainWaregroup.SetRange(Division, BETFNDivision.Code);
                if BETFNMainWaregroup.FindSet() then
                    repeat
                        InsertNode(BETFNMainWaregroup.Code, BETFNMainWaregroup.Description, 1, PresentationOrder);

                        InitializeItemCategory(ItemCategory);
                        ItemCategory.SetRange("BET FN Division", BETFNMainWaregroup.Division);
                        ItemCategory.SetRange("BET FN Main Waregroup", BETFNMainWaregroup.Code);
                        InsertItemCategoryNodes(ItemCategory, 2, PresentationOrder);
                    until BETFNMainWaregroup.Next() = 0;
            end else begin
                InitializeItemCategory(ItemCategory);
                ItemCategory.SetRange("BET FN Division", BETFNDivision.Code);
                InsertItemCategoryNodes(ItemCategory, 2, PresentationOrder);
            end;
        until BETFNDivision.Next() = 0;
    end;

    local procedure BuildTreeWithoutDivision(var PresentationOrder: Code[10])
    var
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        ItemCategory: Record "Item Category";
    begin
        if UseMainWaregroup_G then begin
            BETFNMainWaregroup.Reset();
            BETFNMainWaregroup.SetCurrentKey(Division);
            if BETFNMainWaregroup.FindSet() then
                repeat
                    InsertNode(BETFNMainWaregroup.Code, BETFNMainWaregroup.Description, 0, PresentationOrder);

                    InitializeItemCategory(ItemCategory);
                    ItemCategory.SetRange("BET FN Main Waregroup", BETFNMainWaregroup.Code);
                    InsertItemCategoryNodes(ItemCategory, 1, PresentationOrder);
                until BETFNMainWaregroup.Next() = 0;
        end else begin
            InitializeItemCategory(ItemCategory);
            InsertItemCategoryNodes(ItemCategory, 0, PresentationOrder);
        end;
    end;

    local procedure InitializeItemCategory(var ItemCategory: Record "Item Category")
    begin
        ItemCategory.Reset();
        if UseDivision_G and not UseMainWaregroup_G then
            ItemCategory.SetCurrentKey("BET FN Division")
        else
            if UseDivision_G and UseMainWaregroup_G then
                ItemCategory.SetCurrentKey("BET FN Division", "BET FN Main Waregroup");
    end;

    local procedure InsertItemCategoryNodes(var ItemCategory: Record "Item Category"; Indentation_P: Integer; var PresentationOrder: Code[10])
    begin
        if ItemCategory.FindSet() then
            repeat
                InsertNode(ItemCategory.Code, ItemCategory.Description, Indentation_P, PresentationOrder);
            until ItemCategory.Next() = 0;
    end;

    local procedure ResolveJumpToCode(): Code[20]
    begin
        if CalledFromCode_G = '' then
            exit('');

        Rec.Reset();
        Rec.SetRange(Indentation, CalledFromIndent_G);
        Rec.SetRange("Parent Category", CalledFromCode_G);
        if Rec.FindFirst() then
            exit(Rec.Code);

        exit('');
    end;

    local procedure InsertNode(Code_P: Code[20]; Description_P: Text[100]; Indentation_P: Integer; var PresentationOrder: Code[10])
    begin
        if PresentationOrder = '' then
            PresentationOrder := '0001'
        else
            PresentationOrder := IncStr(PresentationOrder);

        Rec.Init();
        Rec.Code := PresentationOrder;
        Rec."Parent Category" := Code_P;
        Rec.Description := Description_P;
        Rec.Indentation := Indentation_P;
        Evaluate(Rec."Presentation Order", PresentationOrder);
        Rec.Insert();
    end;

    local procedure GetStyleText_FN(): PageStyle
    begin
        if CalledFromCode_G <> '' then
            if (Rec.Indentation = CalledFromIndent_G) and (Rec."Parent Category" = CalledFromCode_G) then
                exit(PageStyle::Attention);

        if Search_G <> '' then
            if CompareSearchString() then
                exit(PageStyle::Favorable);

        case Rec.Indentation of
            0:
                exit(PageStyle::StrongAccent);
            1:
                exit(PageStyle::Strong);
            2:
                exit(PageStyle::None);
        end;
    end;

    local procedure ShowCard_FN()
    begin
        if OpenItemCategoryCard() then
            exit;

        if OpenDivisionCard() then
            exit;

        OpenMainWaregroupCard();
    end;

    local procedure OpenItemCategoryCard(): Boolean
    var
        ItemCategory_LT: Record "Item Category";
        PageManagement: Codeunit "Page Management";
    begin
        if not IsItemCategoryNode() then
            exit(false);

        if ItemCategory_LT.Get(Rec."Parent Category") then
            PageManagement.PageRun(ItemCategory_LT);

        exit(true);
    end;

    local procedure OpenDivisionCard(): Boolean
    var
        Division_LT: Record "BET FN Division";
        PageManagement: Codeunit "Page Management";
    begin
        if not (UseDivision_G and (Rec.Indentation = 0)) then
            exit(false);

        if Division_LT.Get(CopyStr(Rec."Parent Category", 1, MaxStrLen(Division_LT.Code))) then
            PageManagement.PageRun(Division_LT);

        exit(true);
    end;

    local procedure OpenMainWaregroupCard()
    var
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        PageManagement: Codeunit "Page Management";
    begin
        if not ((UseDivision_G and UseMainWaregroup_G and (Rec.Indentation = 1)) or
                ((not UseDivision_G) and UseMainWaregroup_G and (Rec.Indentation = 0)))
        then
            exit;

        if MainWaregroup_LT.Get(CopyStr(Rec."Parent Category", 1, MaxStrLen(MainWaregroup_LT.Code))) then
            PageManagement.PageRun(MainWaregroup_LT);
    end;

    local procedure IsItemCategoryNode(): Boolean
    begin
        if UseDivision_G then
            exit(Rec.Indentation = 2);

        if UseMainWaregroup_G then
            exit(Rec.Indentation = 1);

        exit(Rec.Indentation = 0);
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
        Rec.SetCurrentKey("Presentation Order");
        Curr_L := Rec.Code;
        repeat
            if Rec.Next() = 0 then
                Rec.FindFirst();
            Found_L := CompareSearchString();
        until (Curr_L = Rec.Code) or Found_L;

        SearchFound_G := Found_L;
        if not SearchFound_G then
            Rec.Get(Curr_L);
    end;

    // local procedure SearchFirst()
    // var
    //     Found_L: Boolean;
    //     Curr_L: Code[20];
    // begin
    //     Rec.SetCurrentKey("Presentation Order");
    //     Curr_L := Rec.Code;
    //     SearchFound_G := false;

    //     if not Rec.FindFirst() then
    //         exit;

    //     repeat
    //         Found_L := CompareSearchString();
    //         if Found_L then begin
    //             SearchFound_G := true;
    //             exit;
    //         end;
    //     until Rec.Next() = 0;

    //     if Curr_L <> '' then
    //         Rec.Get(Curr_L);
    // end;

    local procedure SearchPrev()
    var
        Found_L: Boolean;
        Curr_L: Code[20];
    begin
        Rec.SetCurrentKey("Presentation Order");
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

        SearchFound_G := Found_L;
        if not SearchFound_G then
            Rec.Get(Curr_L);
    end;

    local procedure SetCurrentRecord()
    begin
        CurrPage.SetRecord(Rec);
    end;

    local procedure CompareSearchString(): Boolean
    var
        Description_L: Text;
    begin
        Description_L := Rec."Parent Category" + ' - ' + Rec.Description;
        exit(StrPos(UpperCase(Description_L), UpperCase(Search_G)) <> 0);
    end;
}

