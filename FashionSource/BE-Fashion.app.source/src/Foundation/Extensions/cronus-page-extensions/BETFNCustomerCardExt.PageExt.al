/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407696 "BET FN Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addafter(Blocked)
        {
            field("BET FN Customer Block Rsn Code"; Rec."BET FN Customer Block Rsn Code")
            {
                AccessByPermission = tabledata "BET FN Customer Block Reason" = r;
                ApplicationArea = All;
            }
            field("BET FN Customer Block Rsn Desc"; Rec."BET FN Customer Block Rsn Desc")
            {
                AccessByPermission = tabledata "BET FN Customer Block Reason" = r;
                ApplicationArea = All;
                Importance = Additional;
            }
        }
        addlast(General)
        {
            group("BET FN Structure")
            {
                Caption = 'Structure';
                field("BET FN Is Head Establishment"; Rec."BET FN Is Head Establishment")
                {
                    ApplicationArea = All;
                }
                field("BET FN Is Organization Unit"; Rec."BET FN Is Organization Unit")
                {
                    ApplicationArea = All;
                }
                field("BET FN Is Customer"; Rec."BET FN Is Customer")
                {
                    ApplicationArea = All;
                }
                field("BET FN Head Establishment No"; Rec."BET FN Head Establishment No")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("BET FN Organization Unit No"; Rec."BET FN Organization Unit No")
                {
                    ApplicationArea = All;
                }
                field("BET FN Branch No"; Rec."BET FN Branch No")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("BET FN Division No"; Rec."BET FN Division No")
                {
                    ApplicationArea = All;
                }
            }
        }
        addfirst(Payments)
        {
            field("BET FN Type Of Send Invoice"; Rec."BET FN Type Of Send Invoice")
            {
                AccessByPermission = tabledata "BET FN Type Of Send Document" = r;
                ApplicationArea = All;
            }
            field("BET FN Type Of Send Cr Memo"; Rec."BET FN Type Of Send Cr Memo")
            {
                AccessByPermission = tabledata "BET FN Type Of Send Document" = r;
                ApplicationArea = All;
            }
        }
        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
            }
        }
        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
            }
        }
        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
            }
        }
        addafter("Shipping Agent Code")
        {
            field("BET FN Shipping Agent Name"; Rec."BET FN Shipping Agent Name")
            {
                ApplicationArea = All;
            }
        }
        addlast(Shipping)
        {
            field("BET FN Package List"; Rec."BET FN Package List")
            {
                ApplicationArea = All;
            }
        }
        addafter("Combine Shipments")
        {
            field("BET FN Next Combine Doc. Date"; Rec."BET FN Next Combine Doc. Date")
            {
                ApplicationArea = All;
            }
        }
        addafter(Statistics)
        {
            group("BET FN BeFashion")
            {
                Caption = 'BE-terna Fashion';
                field("BET FN Agent No"; Rec."BET FN Agent No")
                {
                    AccessByPermission = tabledata "BET FN Agent" = r;
                    ApplicationArea = All;
                    Visible = false;
                }
                field("BET FN Customer Type"; Rec."BET FN Customer Type")
                {
                    ApplicationArea = All;
                }
                field("BET FN Business Type"; Rec."BET FN Business Type")
                {
                    ApplicationArea = All;
                }
                field("BET FN Customer Group"; Rec."BET FN Customer Group")
                {
                    ApplicationArea = All;
                }
                field("BET FN Customer Group Desc"; Rec."BET FN Customer Group Desc")
                {
                    ApplicationArea = All;
                }
                field("BET FN Get Invoice From"; Rec."BET FN Get Invoice From")
                {
                    ApplicationArea = All;
                }
                field("BET FN No Of Ship To Addresses"; Rec."BET FN No Of Ship To Addresses")
                {
                    ApplicationArea = All;
                }
                field("BET FN Def Ship To Address"; Rec."BET FN Def Ship To Address")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47584: Obsolete field, replaced by MS Base App Field "Ship-to Code". Use that field instead.';
                    ObsoleteTag = '27.2';
                }
                field("BET FN Def Condition"; Rec."BET FN Def Condition")
                {
                    AccessByPermission = tabledata "BET FN Supplier Condition" = r;
                    ApplicationArea = All;
                }
                #region [distribution]
                field("BET FN Block Order"; Rec."BET FN Block Order")
                {
                    ApplicationArea = All;
                }
                #endregion [distribution]
                field("BET FN No Of Branches"; Rec."BET FN No Of Branches")
                {
                    ApplicationArea = All;
                }
                field("BET FN Ring"; Rec."BET FN Ring")
                {
                    AccessByPermission = tabledata "BET FN Ring" = r;
                    ApplicationArea = All;
                }
                field("BET FN Per Order One Whse Shpt"; Rec."BET FN Per Order One Whse Shpt")
                {
                    ApplicationArea = All;
                }
                field(BETFNValueAddedServGrCod; Rec."BET FN Value Added ServGr. Cod")
                {
                    AccessByPermission = tabledata "BET FN Value Added Serv. Group" = r;
                    ApplicationArea = All;
                }
            }
            group("BET FN EDI")
            {
                Caption = 'EDI';
                field("BET FN EDI Partner Code"; Rec."BET FN EDI Partner Code")
                {
                    AccessByPermission = tabledata "BET FN EDI Partner" = r;
                    ApplicationArea = All;
                }
                field("BET FN No Of Customer GLN"; Rec."BET FN No Of Customer GLN")
                {
                    AccessByPermission = tabledata "BET FN GLN Participants" = r;
                    ApplicationArea = All;
                }
            }
            group("BET FN Transfer")
            {
                Caption = 'Transfer Customer';
                field("BET FN Transfer Customer"; Rec."BET FN Transfer Customer")
                {
                    AccessByPermission = tabledata Location = r;
                    ApplicationArea = All;
                }
                field("BET FN Transfer Cust Loc Code"; Rec."BET FN Transfer Cust Loc Code")
                {
                    AccessByPermission = tabledata Location = r;
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("BET FN Transfer Cust Loc Desc"; Rec."BET FN Transfer Cust Loc Desc")
                {
                    AccessByPermission = tabledata Location = r;
                    ApplicationArea = All;
                }
            }
            group("BET FN Shadow Stock")
            {
                Caption = 'Shadow Stock';
                field("BET FN Shadow Loc Customer"; Rec."BET FN Shadow Loc Customer")
                {
                    AccessByPermission = tabledata Location = r;
                    ApplicationArea = All;
                }
                field("BET FN Shadow Location Code"; Rec."BET FN Shadow Location Code")
                {
                    AccessByPermission = tabledata Location = r;
                    ApplicationArea = All;
                }
                field("BET FN Shadow Location Desc"; Rec."BET FN Shadow Location Desc")
                {
                    AccessByPermission = tabledata Location = r;
                    ApplicationArea = All;
                }
            }
        }
        addafter("Disable Search by Name")
        {
            field("BET FN Automatic Ext Texts"; Rec."BET FN Automatic Ext Texts")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
        }
    }

    actions
    {
        addafter("Item References")
        {
            action("BET FN AdvancedTexts")
            {
                AccessByPermission = tabledata "BET FN Advanced Text Mgt Hdr" = r;
                ApplicationArea = All;
                Caption = 'Advanced Texts';
                ToolTip = 'Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                end;
            }
        }
        addafter(Contact)
        {
            action("BET FN Condition")
            {
                AccessByPermission = tabledata "BET FN Supplier Condition" = r;
                ApplicationArea = All;
                Caption = 'Condition';
                ToolTip = 'Condition';
                Image = ApplicationWorksheet;
                RunObject = page "BET FN Supplier Conditions";
                RunPageLink = "Source No." = field("No.");
                RunPageView = sorting(Type, "Source No.", Code)
                                  where(Type = const(Customer));
            }
            action("BET FN Value Added Services")
            {
                AccessByPermission = tabledata "BET FN Value Added Serv. Ass." = r;
                ApplicationArea = All;
                Caption = 'Value Added Services';
                ToolTip = 'Value Added Services';
                Image = ServiceAccessories;

                trigger OnAction()
                var
                    ValueAddedServicesMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
                    RecRef_LRR: RecordRef;
                begin
                    RecRef_LRR.GetTable(Rec);
                    ValueAddedServicesMgt_LC.EditValueAddedServices(RecRef_LRR, true, true);
                end;
            }
        }
        addlast("&Customer")
        {
            action("BET FN &External Documents")
            {
                AccessByPermission = tabledata "BET FN Fashion Document" = r;
                ApplicationArea = All;
                Caption = 'External Documents';
                ToolTip = 'External Documents';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents]
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
            action("BET FN Customer Structure List")
            {
                ApplicationArea = All;
                Caption = 'Customer Structure List';
                ToolTip = 'Customer Structure List';
                Image = Hierarchy;

                trigger OnAction()
                var
                    BETFNCustomerStructList: Page "BET FN Customer Struct List";
                begin
                    BETFNCustomerStructList.SetCustomerNoFilter(Rec."No.");
                    BETFNCustomerStructList.Run();
                end;
            }
            action("BET FN Combine Documents Planning")
            {
                AccessByPermission = tabledata "BET FN Combine Documents Plan." = r;
                ApplicationArea = All;
                Caption = 'Combine Documents Planning';
                ToolTip = 'View or set up Combine Documents intervals for the Customer.';
                Image = BlanketOrder;
                RunObject = page "BET FN Combine Doc. Plan. List";
                RunPageLink = "Customer No." = field("No.");
                RunPageMode = View;
            }
        }
        addlast(History)
        {
            action("BET FN Customer Block Changelog Entries")
            {
                AccessByPermission = tabledata "BET FN Customer Block Reason" = r;
                ApplicationArea = All;
                Caption = 'Customer Block Changelog Entries';
                ToolTip = 'Customer Block Changelog Entries';
                Image = ChangeLog;
                RunObject = page "BET FN Cust Blk Chglog Entrs";
                RunPageLink = "Customer No." = field("No.");
            }
        }
        addlast(Documents)
        {
            action("BET FN Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                ToolTip = 'View the list of ongoing warehouse shipments.';
                Image = Shipment;
                RunObject = page "Warehouse Shipment List";
                RunPageLink = "BET FN Destination Type" = const(Customer),
                                  "BET FN Destination No" = field("No.");
            }
        }
        addlast("Issued Documents")
        {
            group("BET FN Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = PostedOrder;
                action("BET FN Posted Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Invoices';
                    ToolTip = 'Posted Invoices';
                    Image = PostedTaxInvoice;
                    RunObject = page "Posted Sales Invoices";
                    RunPageLink = "Sell-to Customer No." = field("No.");
                    RunPageView = sorting("Sell-to Customer No.", "No.");
                }
                action("BET FN Posted Warehouse Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whs. Shipments';
                    ToolTip = 'Posted Whs. Shipments';
                    Image = PostedShipment;
                    RunObject = page "Posted Whse. Shipment List";
                    RunPageLink = "BET FN Destination Type" = const(Customer),
                                      "BET FN Destination No" = field("No.");
                }
                action("BET FN Posted Sales Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipment';
                    ToolTip = 'Posted Sales Shipment';
                    Image = SalesShipment;
                    RunObject = page "Posted Sales Shipments";
                    RunPageLink = "Sell-to Customer No." = field("No.");
                    RunPageView = sorting("Sell-to Customer No.", "No.");
                }
                action("BET FN Posted Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Credit Memos';
                    ToolTip = 'Posted Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = page "Posted Sales Credit Memos";
                    RunPageLink = "Sell-to Customer No." = field("No.");
                    RunPageView = sorting("Sell-to Customer No.", "No.");
                }
                action("BET FN Posted Return Receipt")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipt';
                    ToolTip = 'Posted Return Receipt';
                    Image = PostedReturnReceipt;
                    RunObject = page "Posted Return Receipts";
                    RunPageLink = "Sell-to Customer No." = field("No.");
                    RunPageView = sorting("Sell-to Customer No.", "External Document No.");
                }
            }
            action("BET FN Sales Order Archive")
            {
                ApplicationArea = All;
                Caption = 'Sales Order Archive';
                ToolTip = 'Sales Order Archive';
                Image = Archive;
                RunObject = page "Sales Order Archives";
                RunPageLink = "Sell-to Customer No." = field("No.");
                RunPageView = sorting("Sell-to Customer No.", "No.");
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN &External Documents_Promoted"; "BET FN &External Documents")
            {
            }
            actionref("BET FN AdvancedTexts_Promoted"; "BET FN AdvancedTexts")
            {
            }
        }
    }
}
