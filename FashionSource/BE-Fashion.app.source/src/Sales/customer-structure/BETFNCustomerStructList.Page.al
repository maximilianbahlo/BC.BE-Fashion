/// <summary>
/// [customer-structure]
/// Modules: 
/// </summary>
page 5407626 "BET FN Customer Struct List"
{
    AccessByPermission = tabledata Customer = r;
    ApplicationArea = All;
    Caption = 'Customer Structure List';
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Customer Structure Buf";
    UsageCategory = ReportsAndAnalysis;
    SourceTableTemporary = true;
    Extensible = true;
    Permissions = tabledata "Customer" = r,
        tabledata "Ship-to Address" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Customer No. Filter"; CustNoFilter_G)
                {
                    ToolTip = 'Specifies the Customer No. Filter.';
                    Caption = 'Customer No. Filter';
                    TableRelation = Customer;

                    trigger OnAssistEdit()
                    var
                        CustomerSearch_LP: Page "BET FN Cust Search";
                    begin
                        Clear(CustomerSearch_LP);
                        CustomerSearch_LP.RunModal();
                        CustNoFilter_G := CustomerSearch_LP.GetSelectedCustomerNo();
                    end;
                }
                field("Customer Name Filter"; CustNameFilter_G)
                {
                    ToolTip = 'Specifies the Customer Name Filter.';
                    Caption = 'Customer Name Filter';
                }
                field("Customer Search Name Filter"; CustSearchNameFilter_G)
                {
                    ToolTip = 'Specifies the Customer Search Name Filter.';
                    Caption = 'Customer Search Name Filter';
                }
                field("Cust. EDI Partner Code Filter"; CustEDIPartnerCodeFilter_G)
                {
                    ToolTip = 'Specifies the Cust. EDI Partner Code Filter.';
                    Caption = 'EDI Partner Code Filter';
                }
                field("<Division No.2>"; DivisionNoFilter_G)
                {
                    ToolTip = 'Specifies the Division No. Filter.';
                    Caption = 'Division No. Filter';
                }
                field("<Branch No.2>"; BranchNoFilter_G)
                {
                    ToolTip = 'Specifies the Branch No. Filter.';
                    Caption = 'Branch No. Filter';
                }
                field("Post Code Filter"; PostCodeFilter_G)
                {
                    ToolTip = 'Specifies the Post Code Filter.';
                    Caption = 'Post Code Filter';
                }
                field("City Filter"; CityFilter_G)
                {
                    ToolTip = 'Specifies the City Filter.';
                    Caption = 'City Filter:';
                }
                field("Country Region Code Filter"; CountryRegionCodeFilter_G)
                {
                    ToolTip = 'Country/Region Code Filter.';
                    Caption = 'Country/Region Code Filter';
                }
                field("<Inactive2>"; InactiveFilter_G)
                {
                    ToolTip = 'Specifies the Activity.';
                    Caption = 'Activity';
                    OptionCaption = 'All,Active,Inactive';
                    Visible = false;
                }
                field("Show Ship To Adresses"; ShowShipToAdresses_G)
                {
                    ToolTip = 'Specifies if Ship-to Adresses will be shown.';
                    Caption = 'Show Ship-to Adresses';
                }
                field("Show Complete Structure"; ShowCompleteStructure_G)
                {
                    ToolTip = 'Specifies if the complete customer structure will be shown.';
                    Caption = 'Show Structure';
                }
                field("CompanyFilter_GT.Name"; CompanyFilter_GT.Name)
                {
                    ToolTip = 'Specifies the assigned Company.';
                    Caption = 'Company assigned';
                    TableRelation = Company;
                    Visible = false;
                }
                field("Insert Counter"; InsertCounter_G)
                {
                    ToolTip = 'Specifies the number of Customers found.';
                    Caption = 'Customer Lines found';
                    Editable = false;
                    Enabled = false;
                    Style = StandardAccent;
                    StyleExpr = true;
                }
            }
            repeater(Group)
            {
                Editable = false;
                IndentationColumn = Rec."Indentation Level";
                ShowAsTree = true;

                field("Line Type"; Rec."Line Type")
                {
                    Editable = false;
                    Enabled = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                    Visible = true;
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Name 2"; Rec."Name 2")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Search Name"; Rec."Search Name")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field(Address; Rec.Address)
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Address 2"; Rec."Address 2")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field(City; Rec.City)
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Post Code"; Rec."Post Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Location Code"; Rec."Location Code")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    StyleExpr = StyleExpression_G;
                }
                field(Contact; Rec.Contact)
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Branch No."; Rec."Branch No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Division No."; Rec."Division No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Ship-to Adress Code"; Rec."Ship-to Adress Code")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Distribution Center"; Rec."Distribution Center")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Source Ship-to-Addr. Cust. No."; Rec."Source Ship-to-Addr. Cust. No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Source Ship-to Code"; Rec."Source Ship-to Code")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Planning Dimension Value 1"; Rec."Planning Dimension Value 1")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Planning Dimension Value 2"; Rec."Planning Dimension Value 2")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Agent No."; Rec."Agent No.")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Basic Gen. Bus. Posting Group"; Rec."Basic Gen. Bus. Posting Group")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Source Type"; Rec."Source Type")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("VAT Registration No."; Rec."VAT Registration No.")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    StyleExpr = StyleExpression_G;
                }
            }
            group("Search Settings")
            {
                Caption = 'Search Settings';
                field("Search Option"; SearchOption_G)
                {
                    ToolTip = 'Specifies the Search Option.';
                    Caption = 'Find What';
                    OptionCaption = 'Any Part of Field,Whole Field,Beginning of Field';
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    ToolTip = 'Specifies if a case-sensitive search should be performed.';
                    Caption = 'Match Case';

                    trigger OnValidate()
                    begin
                        SetParaTallSmall();
                    end;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control71017; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = field("Customer No.");
                SubPageView = sorting("No.");
                Visible = true;
            }
            part(Control71016; "Customer Details FactBox")
            {
                SubPageLink = "No." = field("Customer No.");
                SubPageView = sorting("No.");
            }
            systempart(Control71010; Links)
            {
            }
            systempart(Control71011; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Refresh Cust. Struct. List")
            {
                Caption = 'Refresh Cust. Struct. List';
                ToolTip = 'Refresh Customer Structure List';
                Image = RefreshLines;
                ShortcutKey = 'F7';

                trigger OnAction()
                begin
                    this.CustomerEntriesManagement(false);
                end;
            }
            action("Insert new Customer in Structure")
            {
                Caption = 'Insert new Customer in Structure';
                ToolTip = 'Insert new Customer in Structure';
                Image = Insert;

                trigger OnAction()
                var
                    Customer_LT: Record Customer;
                    CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
                begin
                    Customer_LT.Get(Rec."Customer No.");
                    CustomerStructureMgt_LC.InsertNewCustomer(Customer_LT, Rec."Line Type");
                end;
            }
            action("Update inherited distribution center")
            {
                Caption = 'Update inherited distribution center address.';
                ToolTip = 'Update inherited distribution center address.';
                Image = ShipAddress;

                trigger OnAction()
                var
                    Customer_LT: Record Customer;
                    CustStructListMgt_LC: Codeunit "BET FN Customer Structure Mgt";
                    DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
                begin
                    //Customer Structure Buffer
                    //CurrPage.SetSelectionFilter()
                    if Rec.FindSet() then begin
                        DialogMgt_LC.OpenDialog(Rec.Count(), CopyStr(Rec.TableCaption(), 1, 100));
                        repeat
                            DialogMgt_LC.UpdateDialog(0);
                            Customer_LT.Get(Rec."Customer No.");
                            CustStructListMgt_LC.UpdateDCAdressInStructure(Customer_LT);
                        until Rec.Next() = 0;
                        DialogMgt_LC.CloseDialog();

                    end;
                end;
            }
            action("Create Order")
            {
                Caption = 'Create Order';
                ToolTip = 'Create Order';
                Image = CreateDocument;

                trigger OnAction()
                var
                    CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
                begin
                    CustomerStructureMgt_LC.CreateSalesOrderFromCustomerStructur(Rec, true);
                end;
            }
        }
        area(Navigation)
        {
            action(Card)
            {
                Caption = 'Card';
                ToolTip = 'Show Customer Card';
                Enabled = true;
                Image = Customer;

                trigger OnAction()
                var
                    Customer_LT: Record Customer;
                begin
                    if Customer_LT.Get(Rec."Customer No.") then
                        Page.Run(Page::"Customer Card", Customer_LT);
                end;
            }
            action("Ship-to Addresses")
            {
                Caption = 'Ship-to Addresses';
                ToolTip = 'Show Ship-to Addresses';
                Image = ShipAddress;

                trigger OnAction()
                var
                    Customer_LT: Record Customer;
                    ShipToAdress_LT: Record "Ship-to Address";
                begin
                    if Customer_LT.Get(Rec."Customer No.") then begin
                        ShipToAdress_LT.Reset();
                        ShipToAdress_LT.SetRange("Customer No.", Customer_LT."No.");
                        if ShipToAdress_LT.FindSet() then
                            Page.Run(Page::"Ship-to Address List", ShipToAdress_LT);
                    end;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Refresh Cust. Struct. List_Promoted"; "Refresh Cust. Struct. List")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        StyleExpression_G := Format(SetStyle(Rec));
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        InactiveFilter_G := InactiveFilter_G::Active;
        ShowShipToAdresses_G := true;
        ShowCompleteStructure_G := true;
        SetParaTallSmall();
        this.CustomerEntriesManagement(true);
    end;

    trigger OnClosePage()
    begin
        Clear(this.CustNoFilter_G);
    end;

    var
        CompanyFilter_GT: Record Company;
        RespectTallSmall_G: Boolean;
        ShowCase0InSingleLine_G: Boolean;
        ShowCompleteStructure_G: Boolean;
        ShowShipToAdresses_G: Boolean;
        ParaTallSmall_G: Code[10];
        InsertCounter_G: Integer;
        InactiveFilter_G: Option All,Active,Inactive;
        SearchOption_G: Option "Teil des Feldinhaltes suchen","Nur ganzes Feld suchen","Am Beginn des Feldes";
        StyleExpression_G: Text[30];
        BranchNoFilter_G: Text[100];
        CityFilter_G: Text[100];
        CountryRegionCodeFilter_G: Text[100];
        CustEDIPartnerCodeFilter_G: Text[100];
        CustNoFilter_G: Text[100];
        CustSearchNameFilter_G: Text[100];
        DivisionNoFilter_G: Text[100];
        PostCodeFilter_G: Text[100];
        CustNameFilter_G: Text[250];

    [Obsolete('#48404 Pending removal - Using wrong Datatype (31.0)', '28.0')]
    procedure SetStyleExpression(CustStructBuffer_PT: Record "BET FN Customer Structure Buf"): Text[30]
    var
        StyleExpression_L: Text[30];
    begin
        StyleExpression_L := 'Standard';

        case true of
            CustStructBuffer_PT."Line Type" = CustStructBuffer_PT."Line Type"::"Head Establishment":
                StyleExpression_L := 'Strong';
            CustStructBuffer_PT."Line Type" = CustStructBuffer_PT."Line Type"::"Organization Unit":
                StyleExpression_L := 'StrongAccent';
            CustStructBuffer_PT."Line Type" = CustStructBuffer_PT."Line Type"::Customer:
                StyleExpression_L := 'Favorable';
            else
                StyleExpression_L := 'Standard';
        end;

        exit(StyleExpression_L);
    end;

    procedure SetStyle(CustStructBuffer_PT: Record "BET FN Customer Structure Buf"): PageStyle
    var
        StyleExpression_L: PageStyle;
    begin
        StyleExpression_L := PageStyle::Standard;

        case true of
            CustStructBuffer_PT."Line Type" = CustStructBuffer_PT."Line Type"::"Head Establishment":
                StyleExpression_L := PageStyle::Strong;
            CustStructBuffer_PT."Line Type" = CustStructBuffer_PT."Line Type"::"Organization Unit":
                StyleExpression_L := PageStyle::StrongAccent;
            CustStructBuffer_PT."Line Type" = CustStructBuffer_PT."Line Type"::Customer:
                StyleExpression_L := PageStyle::Favorable;
            else
                StyleExpression_L := PageStyle::Standard;
        end;

        exit(StyleExpression_L);
    end;



    procedure SetParaTallSmall()
    begin
        if RespectTallSmall_G then
            ParaTallSmall_G := ''
        else
            ParaTallSmall_G := '@';
    end;

    procedure UpdateDCAdressInStructure(Customer_PT: Record Customer)
    var
        ShipToAddress_LT: Record "Ship-to Address";
        CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
        Index_L: Integer;
    begin
        for Index_L := 1 to 2 do begin
            ShipToAddress_LT.Reset();
            case Index_L of
                1:
                    if Customer_PT."BET FN Head Establishment No" <> '' then
                        ShipToAddress_LT.SetRange("Customer No.", Customer_PT."BET FN Head Establishment No")
                    else
                        ShipToAddress_LT.SetRange("Customer No.", Customer_PT."No.");
                2:
                    if Customer_PT."BET FN Organization Unit No" <> '' then
                        ShipToAddress_LT.SetRange("Customer No.", Customer_PT."BET FN Organization Unit No")
                    else
                        exit;
            end;
            ShipToAddress_LT.SetRange("BET FN Distribution Center", true);
            if ShipToAddress_LT.FindSet(false) then
                repeat
                    CustomerStructureMgt_LC.UpdateDCAddress(ShipToAddress_LT);
                until ShipToAddress_LT.Next() = 0;
        end;
    end;

    procedure SetCustomerEntries()
    var
        CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
    begin
        Rec.Reset();
        Rec.DeleteAll();
        CustomerStructureMgt_LC.SetFilters(CustNoFilter_G,
                                           CustNameFilter_G,
                                           CustSearchNameFilter_G,
                                           CustEDIPartnerCodeFilter_G,
                                           ShowCompleteStructure_G,
                                           ShowShipToAdresses_G,
                                           DivisionNoFilter_G,
                                           BranchNoFilter_G,
                                           PostCodeFilter_G,
                                           CountryRegionCodeFilter_G,
                                           InactiveFilter_G,
                                           ShowCase0InSingleLine_G,
                                           SearchOption_G,
                                           ParaTallSmall_G,
                                           CityFilter_G,
                                           CompanyFilter_GT);
        CustomerStructureMgt_LC.TraverseCustomers(Rec);
        InsertCounter_G := CustomerStructureMgt_LC.GetInsertCounter();
        CurrPage.Update(false);
    end;

    procedure CustomerEntriesManagement(SkipConfirmManagement: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        RefreshQst: Label 'Refresh?';
    begin
        if StrLen(this.CustNoFilter_G) <> 0 then
            if not SkipConfirmManagement then begin
                if ConfirmManagement.GetResponse(RefreshQst, false) then
                    this.SetCustomerEntries();
            end else
                this.SetCustomerEntries();
    end;

    procedure SetCustomerNoFilter(CustomerNoFilter: Text[100])
    begin
        CustNoFilter_G := CustomerNoFilter;
    end;
}

