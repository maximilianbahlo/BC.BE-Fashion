page 5407529 "Customer Structure List"
{
    Caption = 'Customer Structure List';
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "Customer Structure Buffer";
    UsageCategory = Documents;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Customer No. Filter"; CustNoFilter_G)
                {
                    Caption = 'Customer No. Filter';
                    TableRelation = Customer;

                    trigger OnAssistEdit()
                    var
                        CustomerSearch_LP: Page "Customer Search";
                    begin
                        Clear(CustomerSearch_LP);
                        //CustomerSearch_LP.CalledFromSingleField();
                        CustomerSearch_LP.RunModal();
                        CustNoFilter_G := CustomerSearch_LP.GetSelectedCustomerNo();
                    end;
                }
                field("Customer Name Filter"; CustNameFilter_G)
                {
                    Caption = 'Customer Name Filter';
                }
                field("Customer Search Name Filter"; CustSearchNameFilter_G)
                {
                    Caption = 'Customer Search Name Filter';
                }
                field("Cust. EDI Partner Code Filter"; CustEDIPartnerCodeFilter_G)
                {
                    Caption = 'EDI Partner Code Filter';
                }
                field("<Division No.2>"; DivisionNoFilter_G)
                {
                    Caption = 'Division No. Filter';
                }
                field("<Branch No.2>"; BranchNoFilter_G)
                {
                    Caption = 'Branch No. Filter';
                }
                field("Post Code Filter"; PostCodeFilter_G)
                {
                    Caption = 'Post Code Filter';
                }
                field("City Filter"; CityFilter_G)
                {
                    Caption = 'City Filter:';
                }
                field("Country Region Code Filter"; CountryRegionCodeFilter_G)
                {
                    Caption = 'Country/Region Code Filter';
                }
                field("<Inactive2>"; InactiveFilter_G)
                {
                    Caption = 'Activity';
                    OptionCaption = 'All,Active,Inactive';
                    Visible = false;
                }
                field("Show Ship To Adresses"; ShowShipToAdresses_G)
                {
                    Caption = 'Show Ship-to Adresses';
                }
                field("Show Complete Structure"; ShowCompleteStructure_G)
                {
                    Caption = 'Show Structure';
                }
                field("CompanyFilter_GT.Name"; CompanyFilter_GT.Name)
                {
                    Caption = 'Company assigned';
                    TableRelation = Company;
                    Visible = false;
                }
                field("Insert Counter"; InsertCounter_G)
                {
                    Caption = 'Customer Lines found';
                    Editable = false;
                    Enabled = false;
                    Style = StandardAccent;
                    StyleExpr = TRUE;
                }
            }
            repeater(Group)
            {
                Editable = false;
                IndentationColumn = "Indentation Level";
                ShowAsTree = true;
                field("Line Type"; "Line Type")
                {
                    Editable = false;
                    Enabled = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Customer No."; "Customer No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                    Visible = true;
                }
                field(Name; Name)
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Name 2"; "Name 2")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Search Name"; "Search Name")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field(Address; Address)
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Address 2"; "Address 2")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field(City; City)
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Post Code"; "Post Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Location Code"; "Location Code")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Phone No."; "Phone No.")
                {
                    StyleExpr = StyleExpression_G;
                }
                field(Contact; Contact)
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Branch No."; "Branch No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Division No."; "Division No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Ship-to Adress Code"; "Ship-to Adress Code")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Distribution Center"; "Distribution Center")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Source Ship-to-Addr. Cust. No."; "Source Ship-to-Addr. Cust. No.")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Source Ship-to Code"; "Source Ship-to Code")
                {
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Planning Dimension Value 1"; "Planning Dimension Value 1")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Planning Dimension Value 2"; "Planning Dimension Value 2")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Agent No."; "Agent No.")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Agent Name"; "Agent Name")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Basic Gen. Bus. Posting Group"; "Basic Gen. Bus. Posting Group")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Source Type"; "Source Type")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("VAT Registration No."; "VAT Registration No.")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Currency Code"; "Currency Code")
                {
                    StyleExpr = StyleExpression_G;
                }
            }
            group("Search Settings")
            {
                Caption = 'Search Settings';
                field("Search Option"; SearchOption_G)
                {
                    Caption = 'Find &What';
                    OptionCaption = 'Any Part of Field,Whole Field,Beginning of Field';
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    Caption = 'Match &Case';

                    trigger OnValidate()
                    begin
                        SetParaTallSmall();
                    end;
                }
            }
        }
        area(factboxes)
        {
            part(Control71017; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = FIELD("Customer No.");
                SubPageView = SORTING("No.");
                Visible = true;
            }
            part(Control71016; "Customer Details FactBox")
            {
                SubPageLink = "No." = FIELD("Customer No.");
                SubPageView = SORTING("No.");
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
        area(processing)
        {
            action("Refresh Cust. Struct. List")
            {
                Caption = 'Refresh Cust. Struct. List';
                Image = RefreshLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
                    RefreshQst: Label 'Refresh?';
                begin
                    if Confirm(RefreshQst) then begin
                        Reset();
                        DeleteAll();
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
                end;
            }
            // action("Copy Customer")
            // {
            //     Caption = 'Copy Customer';
            //     Ellipsis = true;
            //     Enabled = false;
            //     Image = ChangeCustomer;
            //     Promoted = true;
            //     PromotedCategory = Process;

            //     trigger OnAction()
            //     var
            //         Customer_LT: Record Customer;
            //     begin
            //         //TODo
            //         /*
            //         Customer_LT.GET("Customer No.");
            //         CopyCustomer_LR.SetSourceCustomer(Customer_LT);
            //         CopyCustomer_LR.RUNMODAL;
            //         */
            //     end;
            // }
            action("Insert new Customer in Structure")
            {
                Caption = 'Insert new Customer in Structure';
                Image = Insert;

                trigger OnAction()
                var
                    Customer_LT: Record Customer;
                    CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
                begin
                    Customer_LT.Get("Customer No.");
                    CustomerStructureMgt_LC.InsertNewCustomer(Customer_LT, "Line Type");
                end;
            }
            action("Update inherited distribution center")
            {
                Caption = 'Update inherited distribution center adress.';
                Image = ShipAddress;

                trigger OnAction()
                var
                    Customer_LT: Record Customer;
                    CustStructListMgt_LC: Codeunit "Customer Structure Mgt.";
                    DialogMgt_LC: Codeunit "Dialog Mgt.";
                begin
                    //Customer Structure Buffer
                    //CurrPage.SETSELECTIONFILTER()
                    if FindSet() then begin
                        DialogMgt_LC.OpenDialog(Rec.Count(), Rec.TableCaption());
                        repeat
                            DialogMgt_LC.UpdateDialog(0);
                            Customer_LT.Get("Customer No.");
                            CustStructListMgt_LC.UpdateDCAdressInStructure(Customer_LT);
                        until Next() = 0;
                        DialogMgt_LC.CloseDialog();

                    end;
                end;
            }
            action("Create Order")
            {
                Caption = 'Create Order';
                Image = CreateDocument;

                trigger OnAction()
                var
                    CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
                begin
                    CustomerStructureMgt_LC.CreateSalesOrderFromCustomerStructur(Rec, true);
                end;
            }
        }
        area(navigation)
        {
            action(Card)
            {
                Caption = 'Card';
                Enabled = true;
                Image = Customer;

                trigger OnAction()
                var
                    Customer_LT: Record Customer;
                begin
                    if Customer_LT.Get("Customer No.") then
                        Page.Run(Page::"Customer Card", Customer_LT);
                end;
            }
            action("Ship-to Addresses")
            {
                Caption = 'Ship-to Addresses';
                Image = ShipAddress;

                trigger OnAction()
                var
                    ShipToAdress_LT: Record "Ship-to Address";
                    Customer_LT: Record Customer;
                begin
                    if Customer_LT.Get("Customer No.") then begin
                        ShipToAdress_LT.Reset();
                        ShipToAdress_LT.SetRange("Customer No.", Customer_LT."No.");
                        if ShipToAdress_LT.FindSet() then
                            Page.Run(Page::"Ship-to Address List", ShipToAdress_LT);
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        StyleExpression_G := SetStyleExpression(Rec);
    end;

    trigger OnOpenPage()
    begin
        Reset();
        DeleteAll();
        InactiveFilter_G := InactiveFilter_G::Active;
        ShowShipToAdresses_G := true;
        ShowCompleteStructure_G := true;
        SetParaTallSmall();
    end;

    var
        CompanyFilter_GT: Record Company;
        StyleExpression_G: Text[30];
        CustNoFilter_G: Text[100];
        CustNameFilter_G: Text[250];
        CustSearchNameFilter_G: Text[100];
        CustEDIPartnerCodeFilter_G: Text[100];
        ShowCompleteStructure_G: Boolean;
        ShowShipToAdresses_G: Boolean;
        DivisionNoFilter_G: Text[100];
        InactiveFilter_G: Option All,Active,Inactive;
        BranchNoFilter_G: Text[100];
        PostCodeFilter_G: Text[100];
        CountryRegionCodeFilter_G: Text[100];
        ShowCase0InSingleLine_G: Boolean;
        SearchOption_G: Option "Teil des Feldinhaltes suchen","Nur ganzes Feld suchen","Am Beginn des Feldes";
        RespectTallSmall_G: Boolean;
        ParaTallSmall_G: Code[10];
        CityFilter_G: Text[100];
        InsertCounter_G: Integer;

    [Scope('OnPrem')]
    procedure SetStyleExpression(CustStructBuffer_PT: Record "Customer Structure Buffer"): Text[30]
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
        //StyleExpression_L := 'Subordinate';
        end;

        exit(StyleExpression_L);
    end;

    [Scope('OnPrem')]
    procedure SetParaTallSmall()
    begin
        if RespectTallSmall_G then
            ParaTallSmall_G := ''
        else
            ParaTallSmall_G := '@';
    end;

    [Scope('OnPrem')]
    procedure UpdateDCAdressInStructure(Customer_PT: Record Customer)
    var
        ShipToAddress_LT: Record "Ship-to Address";
        CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
        Index_L: Integer;
    begin
        //HB STK 04.02.2015
        for Index_L := 1 to 2 do begin
            ShipToAddress_LT.Reset();
            case Index_L of
                1:
                    if Customer_PT."Head Establishment" <> '' then
                        ShipToAddress_LT.SetRange("Customer No.", Customer_PT."Head Establishment")
                    else
                        ShipToAddress_LT.SetRange("Customer No.", Customer_PT."No.");
                2:
                    if Customer_PT."Organization Unit No." <> '' then
                        ShipToAddress_LT.SetRange("Customer No.", Customer_PT."Organization Unit No.")
                    else
                        exit;
            end;
            ShipToAddress_LT.SetRange("Distribution Center", true);
            if ShipToAddress_LT.FindSet(false) then
                repeat
                    CustomerStructureMgt_LC.UpdateDCAddress(ShipToAddress_LT);
                until ShipToAddress_LT.Next() = 0;
        end;
    end;
}

