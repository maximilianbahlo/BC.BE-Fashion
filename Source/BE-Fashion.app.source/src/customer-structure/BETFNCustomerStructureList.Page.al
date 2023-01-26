/// <summary>
/// [customer-structure]
/// Modules: 
/// </summary>
page 5407529 "BET FN Customer Structure List"
{
    ApplicationArea = All;
    Caption = 'Customer Structure List';
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Customer Structure Buf";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No. Filter.';
                    Caption = 'Customer No. Filter';
                    TableRelation = Customer;

                    trigger OnAssistEdit()
                    var
                        CustomerSearch_LP: Page "BET FN Customer Search";
                    begin
                        Clear(CustomerSearch_LP);
                        //CustomerSearch_LP.CalledFromSingleField();
                        CustomerSearch_LP.RunModal();
                        CustNoFilter_G := CustomerSearch_LP.GetSelectedCustomerNo();
                    end;
                }
                field("Customer Name Filter"; CustNameFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Name Filter.';
                    Caption = 'Customer Name Filter';
                }
                field("Customer Search Name Filter"; CustSearchNameFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Search Name Filter.';
                    Caption = 'Customer Search Name Filter';
                }
                field("Cust. EDI Partner Code Filter"; CustEDIPartnerCodeFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cust. EDI Partner Code Filter.';
                    Caption = 'EDI Partner Code Filter';
                }
                field("<Division No.2>"; DivisionNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division No. Filter.';
                    Caption = 'Division No. Filter';
                }
                field("<Branch No.2>"; BranchNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch No. Filter.';
                    Caption = 'Branch No. Filter';
                }
                field("Post Code Filter"; PostCodeFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Code Filter.';
                    Caption = 'Post Code Filter';
                }
                field("City Filter"; CityFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the City Filter.';
                    Caption = 'City Filter:';
                }
                field("Country Region Code Filter"; CountryRegionCodeFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Country/Region Code Filter.';
                    Caption = 'Country/Region Code Filter';
                }
                field("<Inactive2>"; InactiveFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activity.';
                    Caption = 'Activity';
                    OptionCaption = 'All,Active,Inactive';
                    Visible = false;
                }
                field("Show Ship To Adresses"; ShowShipToAdresses_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Ship-to Adresses will be shown.';
                    Caption = 'Show Ship-to Adresses';
                }
                field("Show Complete Structure"; ShowCompleteStructure_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the complete customer structure will be shown.';
                    Caption = 'Show Structure';
                }
                field("CompanyFilter_GT.Name"; CompanyFilter_GT.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the assigned Company.';
                    Caption = 'Company assigned';
                    TableRelation = Company;
                    Visible = false;
                }
                field("Insert Counter"; InsertCounter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Customers found.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    Enabled = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                    Visible = true;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Name 2"; Rec."Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name 2.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Search Name"; Rec."Search Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Name.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Address.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Address 2.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the City.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Code.';
                    StyleExpr = StyleExpression_G;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                    StyleExpr = StyleExpression_G;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phone No.';
                    StyleExpr = StyleExpression_G;
                }
                field(Contact; Rec.Contact)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact No.';
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Branch No."; Rec."Branch No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch No.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Division No."; Rec."Division No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division No.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Ship-to Adress Code"; Rec."Ship-to Adress Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Adress Code.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Distribution Center"; Rec."Distribution Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution Center.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Source Ship-to-Addr. Cust. No."; Rec."Source Ship-to-Addr. Cust. No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Ship-to-Addr. Cust. No.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Source Ship-to Code"; Rec."Source Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Ship-to Code.';
                    Editable = false;
                    StyleExpr = StyleExpression_G;
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Method Code.';
                    StyleExpr = StyleExpression_G;
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Terms Code.';
                    StyleExpr = StyleExpression_G;
                }
                field("Planning Dimension Value 1"; Rec."Planning Dimension Value 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Dimension Value 1.';
                    StyleExpr = StyleExpression_G;
                }
                field("Planning Dimension Value 2"; Rec."Planning Dimension Value 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Dimension Value 2.';
                    StyleExpr = StyleExpression_G;
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                    StyleExpr = StyleExpression_G;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Name.';
                    StyleExpr = StyleExpression_G;
                }
                field("Basic Gen. Bus. Posting Group"; Rec."Basic Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Basic Gen. Bus. Posting Group.';
                    StyleExpr = StyleExpression_G;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("VAT Registration No."; Rec."VAT Registration No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Registration No.';
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility Center.';
                    StyleExpr = StyleExpression_G;
                    Visible = false;
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                    StyleExpr = StyleExpression_G;
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesperson Code.';
                    StyleExpr = StyleExpression_G;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                    StyleExpr = StyleExpression_G;
                }
            }
            group("Search Settings")
            {
                Caption = 'Search Settings';
                field("Search Option"; SearchOption_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Option.';
                    Caption = 'Find &What';
                    OptionCaption = 'Any Part of Field,Whole Field,Beginning of Field';
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a case-sensitive search should be performed.';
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
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Customer No.");
                SubPageView = SORTING("No.");
                Visible = true;
            }
            part(Control71016; "Customer Details FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Customer No.");
                SubPageView = SORTING("No.");
            }
            systempart(Control71010; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control71011; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Refresh Cust. Struct. List")
            {
                ApplicationArea = All;
                Caption = 'Refresh Cust. Struct. List';
                Tooltip = 'Refresh Customer Structure List';
                Image = RefreshLines;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
                    RefreshQst: Label 'Refresh?';
                begin
                    if Confirm(RefreshQst) then begin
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
                end;
            }
            // action("Copy Customer")
            // {
            //    ApplicationArea = All;
            //     Caption = 'Copy Customer';
            // Tooltip = 'Copy Customer';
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
            //         Customer_LT.Get("Customer No.");
            //         CopyCustomer_LR.SetSourceCustomer(Customer_LT);
            //         CopyCustomer_LR.RunModal();
            //         */
            //     end;
            // }
            action("Insert new Customer in Structure")
            {
                ApplicationArea = All;
                Caption = 'Insert new Customer in Structure';
                Tooltip = 'Insert new Customer in Structure';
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
                ApplicationArea = All;
                Caption = 'Update inherited distribution center address.';
                Tooltip = 'Update inherited distribution center address.';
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
                        DialogMgt_LC.OpenDialog(Rec.Count(), Rec.TableCaption());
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
                ApplicationArea = All;
                Caption = 'Create Order';
                Tooltip = 'Create Order';
                Image = CreateDocument;

                trigger OnAction()
                var
                    CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
                begin
                    CustomerStructureMgt_LC.CreateSalesOrderFromCustomerStructur(Rec, true);
                end;
            }
        }
        area(navigation)
        {
            action(Card)
            {
                ApplicationArea = All;
                Caption = 'Card';
                Tooltip = 'Show Customer Card';
                Enabled = true;
                Image = Customer;

                trigger OnAction()
                var
                    Customer_LT: Record Customer;
                begin
                    if Customer_LT.Get(Rec."Customer No.") then begin
                        Page.Run(Page::"Customer Card", Customer_LT);
                    end;
                end;
            }
            action("Ship-to Addresses")
            {
                ApplicationArea = All;
                Caption = 'Ship-to Addresses';
                Tooltip = 'Show Ship-to Addresses';
                Image = ShipAddress;

                trigger OnAction()
                var
                    ShipToAdress_LT: Record "Ship-to Address";
                    Customer_LT: Record Customer;
                begin
                    if Customer_LT.Get(Rec."Customer No.") then begin
                        ShipToAdress_LT.Reset();
                        ShipToAdress_LT.SetRange("Customer No.", Customer_LT."No.");
                        if ShipToAdress_LT.FindSet() then begin
                            Page.Run(Page::"Ship-to Address List", ShipToAdress_LT);
                        end;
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
        StyleExpression_G := SetStyleExpression(Rec);
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        Rec.DeleteAll();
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
        //StyleExpression_L := 'Subordinate';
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
        //HB STK 04.02.2015
        for Index_L := 1 to 2 do begin
            ShipToAddress_LT.Reset();
            case Index_L of
                1:
                    begin
                        if Customer_PT."BET FN Head Establishment No" <> '' then
                            ShipToAddress_LT.SetRange("Customer No.", Customer_PT."BET FN Head Establishment No")
                        else
                            ShipToAddress_LT.SetRange("Customer No.", Customer_PT."No.");
                    end;
                2:
                    begin
                        if Customer_PT."BET FN Organization Unit No" <> '' then
                            ShipToAddress_LT.SetRange("Customer No.", Customer_PT."BET FN Organization Unit No")
                        else
                            exit;
                    end;
            end;
            ShipToAddress_LT.SetRange("BET FN Distribution Center", true);
            if ShipToAddress_LT.FindSet(false) then begin
                repeat
                    CustomerStructureMgt_LC.UpdateDCAddress(ShipToAddress_LT);
                until ShipToAddress_LT.Next() = 0;
            end;
        end;
    end;
}

