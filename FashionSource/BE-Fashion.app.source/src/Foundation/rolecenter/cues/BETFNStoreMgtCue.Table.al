/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5079234 "BET FN Store Mgt Cue"
{
    Caption = 'Store Management Cue';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }
        field(10; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(11; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(12; "Central Location Filter"; Code[10])
        {
            Caption = 'Central Location Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(13; "Other Location Filter"; Code[10])
        {
            Caption = 'Other Location Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(14; "Replenishment Filter"; Integer)
        {
            Caption = 'Replenishment Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(15; "Rejection Date Filter"; DateTime)
        {
            Caption = 'Rejection Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(16; "Price Mgt Compl Date Filter"; DateTime)
        {
            Caption = 'Price Management Completed Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(17; "Pull Backs Compl Date Filter"; Date)
        {
            Caption = 'Pull Backs Completed Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(18; "Restacking Compl Date Filter"; Date)
        {
            Caption = 'Restacking Completed Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(19; "Reduction Date Filter"; Date)
        {
            Caption = 'Reduction Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(4; "ItemRequest Compl Date Filter"; DateTime)
        {
            Caption = 'ItemRequest Completed Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(50; "Sales Orders"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type" = const(Order),
                                                     "Location Code" = field("Location Filter")));
            Caption = 'Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Warehouse Receipts"; Integer)
        {
            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("Location Filter")));
            Caption = 'Warehouse Receipts';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies how many warehouse receipt are to be processed.';
        }
        field(52; "Sales Return Orders"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type" = const("Return Order"),
                                                     "Location Code" = field("Location Filter")));
            Caption = 'Sales Return Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Sales Return Orders field.';
        }
        field(53; "Transfer Orders to Location"; Integer)
        {
            CalcFormula = count("Transfer Header" where("Transfer-to Code" = field("Location Filter"),
                                                         Status = filter(Released),
                                                         "BET FN Quantity Shipped" = filter(> 0)));
            Caption = 'Transfer Orders - To Receive';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of transfer orders for your store (location).';
        }
        field(54; Packages; Integer)
        {
            CalcFormula = count("BET FN Package Header");
            Caption = 'Packages';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Packages field.';
        }
        field(55; "Warehouse Shipments"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header" where("Location Code" = field("Location Filter")));
            Caption = 'Warehouse Shipments';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Warehouse Shipments field.';
        }
        field(56; "Purchase Return Orders"; Integer)
        {
            CalcFormula = count("Purchase Header" where("Document Type" = const("Return Order"),
                                                     "Location Code" = field("Location Filter")));
            Caption = 'Purchase Return Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Return Orders field.';
        }
        field(57; "Transfer Orders from Location"; Integer)
        {
            CalcFormula = count("Transfer Header" where("Transfer-from Code" = field("Location Filter"),
                                                         Status = filter(Released),
                                                         "BET FN Outstanding Quantity" = filter(> 0)));
            Caption = 'Transfer Orders - To Ship';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of transfer orders for your store (location).';
        }

        field(59; "Price Management - Open"; Integer)
        {
            CalcFormula = count("BET FN Price Mgt Header" where(Status = filter(Open)));
            Caption = 'Price Management - Open';
            Editable = false;
            FieldClass = FlowField;
            BlankZero = true;
            ToolTip = 'Specifies the no. of open price managements.';
        }
        field(60; "Label Print Jobs - Open"; Integer)
        {
            CalcFormula = count("BET FN Label Print Job Header" where(Status = const(Open),
                                                                    "Location Code" = field("Location Filter")));
            Caption = 'Label Print Jobs - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of open label print jobs for your store.';
        }
        field(61; "Label Print Jobs - Released"; Integer)
        {
            CalcFormula = count("BET FN Label Print Job Header" where(Status = const(Released),
                                                                    "Location Code" = field("Location Filter")));
            Caption = 'Label Print Jobs - Released';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of released label print jobs for your store.';
        }
        field(62; "Purchase Orders"; Integer)
        {
            CalcFormula = count("Purchase Header" where("Document Type" = const(Order),
                                                       "Location Code" = field("Location Filter")));
            Caption = 'Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Orders field.';
        }
        #region Multi-Channel
        field(63; "Packages In Transit To Store"; Integer)
        {
            CalcFormula = count("BET FN Package Header Archive" where("Package Received" = const(false),
                                                                      "BET FN Receiving Location Code" = field("Location Filter")));
            Caption = 'Packages in transit to Store';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of packages created by the multi-channel process "delivery to store" that are in transit to this store.';
        }
        field(64; "Packages to be Claimed"; Integer)
        {
            CalcFormula = count("BET FN Package Header Archive" where("Package Received" = const(true),
                                                                      "Package Claimed" = const(false),
                                                                      "BET FN Receiving Location Code" = field("Location Filter")));
            Caption = 'Packages to be Claimed';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of packages created by the multi-channel process "delivery to store" that are ready to be claimed.';
        }
        field(65; "Sales Orders for Collect"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type" = const(Order),
                                                     Status = const(Open),
                                                     "BET FN In-house Collection" = const(true),
                                                     "Location Code" = field("Location Filter")));
            Caption = 'Sales Orders for In-house Collection';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Open Sales Orders for In-house Collection.';
        }
        field(66; "Warehouse Shipments to pick"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header" where("BET FN In-house Collection" = const(true),
                                                                  "Location Code" = field("Location Filter")));
            Caption = 'Warehouse Shipments to pick';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Warehouse Shipments for In-house Collection to be picked.';
        }
        field(67; "Posted WS to collect"; Integer)
        {
            CalcFormula = count("Posted Whse. Shipment Header" where("BET FN In-house Collection" = const(true),
                                                                     "BET FN Collected" = const(false),
                                                                     "Location Code" = field("Location Filter")));
            Caption = 'Posted Warehouse Shipments to collect';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Posted Warehouse Shipments to be collected in-house.';
        }
        #endregion Multi-Channel
        field(3; "Item Requests not received"; Integer)
        {
            CalcFormula = count("BET FN Item Request Header" where(
                "Location Code" = field("Location Filter"),
                "Contact informed" = const(false),
                SystemModifiedAt = field("ItemRequest Compl Date Filter")
                )
            );
            Caption = 'Item Requests';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of item requests not received by your store.';
        }
        field(70; "Item Request To Ship"; Integer)
        {
            CalcFormula = count("Transfer Header" where("BET FN Source Type2" = const("Item Request"),
                                                        "Transfer-from Code" = field("Location Filter"),
                                                        "BET FN Outstanding Quantity" = filter(> 0),
                                                        Status = filter(Released)));
            Caption = 'Item Request - To Ship';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of the item requests another store requested and are released. The number is based on released transfer orders, created by an item request and has your store as the transfer-from code with any outstanding quantity.';
        }
        field(700; "Item Request To Receive"; Integer)
        {
            CalcFormula = count("Transfer Header" where("BET FN Source Type2" = const("Item Request"),
                                                        "Transfer-to Code" = field("Location Filter"),
                                                        "BET FN Quantity Shipped" = filter(> 0),
                                                        Status = filter(Released)));
            Caption = 'Item Request - To Receive';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of the item requests your store requested and are in progress. The number is based on released transfer orders, created by an item request and has your store as the transfer-to code with an outstanding quantity.';
        }
        field(71; "Received not informed"; Integer)
        {
            CalcFormula = count("BET FN Item Request Header" where("Last Receipt Date" = filter(<> ''),
                                                                "Contact informed" = filter(false)));
            Caption = 'Received not informed';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the receipt of the item.';
        }
        field(72; "Canceled not informed"; Integer)
        {
            CalcFormula = count("BET FN Item Request Header" where(Canceled = filter(true),
                                                                "Contact informed" = filter(false)));
            Caption = 'Canceled not informed';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the cancellation.';
        }
        field(73; "Open Scan Check Phys. Inv. Rec"; Integer)
        {
            CalcFormula = count("Phys. Invt. Record Header" where(Status = filter(Open),
                                                                "Location Code" = field("Location Filter")));
            Caption = 'Open Scan Check Phys. Inv. Rec';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the amount of open phys. inventory to scan.';
        }
        field(74; "Outgoing Transfer"; Integer)
        {
            CalcFormula = count("Transfer Header" where("Transfer-from Code" = field("Location Filter"),
                                    "BET FN Source Type" = field("Replenishment Filter")));
            Caption = 'Outgoing Transfer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(75; "Incoming Transfer"; Integer)
        {
            CalcFormula = count("Transfer Header" where("Transfer-to Code" = field("Location Filter"),
                                    "Transfer-from Code" = field("Other Location Filter")));
            Caption = 'Incoming Transfer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(76; "Incoming Transfer CL"; Integer)
        {
            CalcFormula = count("Transfer Header" where("Transfer-to Code" = field("Location Filter"),
                                    "Transfer-from Code" = field("Central Location Filter")));
            Caption = 'Incoming Transfer CL';
            Editable = false;
            FieldClass = FlowField;
        }
        field(80; "Rest. No of L Scan not starte"; Integer)
        {
            CalcFormula = count("BET FN Restacking Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan started" = const(false)));
            Caption = 'Restacking - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies no. of open restackings for your store.';
        }
        field(81; "Rest. No of L Scan start nfin"; Integer)
        {
            CalcFormula = count("BET FN Restacking Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan started" = const(true),
                                                                        "Scan finished" = const(false)));
            Caption = 'Restacking - In Progress';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of restackings in progress for your store.';
        }
        field(82; "Rest. No of L Scan finished"; Integer)
        {
            CalcFormula = count("BET FN Restacking Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan started" = const(true),
                                                                        "Scan finished" = const(true),
                                                                        "Document finished" = const(false),
                                                                        "Scan finished Date" = field("Restacking Compl Date Filter")));
            Caption = 'Restacking - Completed';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of completed restackings for your store.';
        }
        field(90; "No. of Loc. Scan not started"; Integer)
        {
            CalcFormula = count("BET FN Pull Back Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan Started" = const(false)));
            Caption = 'Pull Backs - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of open pull backs.';
        }
        field(91; "No. of Loc. Scan startnot fin"; Integer)
        {
            CalcFormula = count("BET FN Pull Back Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan Started" = const(true),
                                                                        "Scan Finished" = const(false)));
            Caption = 'Pull Backs - In Progress';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of pull backs in progress.';
        }
        field(92; "No. of Loc. Scan finished"; Integer)
        {
            CalcFormula = count("BET FN Pull Back Scan Request" where("From Location Code" = field("Location Filter"),
                                                                        "Scan Started" = const(true),
                                                                        "Scan Finished" = const(true),
                                                                        "Document Finished" = const(false),
                                                                        "Scan Finished Date" = field("Pull Backs Compl Date Filter")));
            Caption = 'Pull Backs - Completed';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of completed pull cacks.';
        }
        field(93; "Rejected Items"; Integer)
        {
            CalcFormula = count("BET FN Item Request Line" where("Location Code" = field("Location Filter"),
                                                                    Canceled = const(true),
                                                                    SystemCreatedAt = field("Rejection Date Filter")));
            Caption = 'Rejected Items';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of rejected item requests your store requested.';
        }
        field(94; "Price Management Completed"; Integer)
        {
            CalcFormula = count("BET FN Price Mgt Header" where(Status = const(Processed),
                                                                SystemModifiedAt = field("Price Mgt Compl Date Filter")));
            Caption = 'Price Management - Completed';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of completed price managements.';
        }
        field(95; "Whse. Rcpt. from Purch. Orders"; Integer)
        {
            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("Location Filter"),
                                                                "BET FN Source Type" = filter('39|5079481'))); // Purchase Line & INDESADV Header
            Caption = 'Receipts - Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of warehouse receipts created from purchase orders for your store (location).';
        }
        field(96; "Whse. Rcpt. from Trans. Orders"; Integer)
        {
            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("Location Filter"),
                                                                "BET FN Source Type" = const(Database::"Transfer Line")));
            Caption = 'Receipts - Transfer Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of warehouse receipts created from transfer orders for your store (location).';
        }
        field(97; "Whse. Rcpt. from Item Requests"; Integer)
        {
            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("Location Filter"),
                                                                "BET FN Source Type" = const(Database::"Transfer Line"),
                                                                "BET FN TO Source Type2" = const("Item Request")));
            Caption = 'Receipts - Item Requests';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of warehouse receipts created from item requests for your store (location).';
        }
        field(98; "Open Price Notifications"; Integer)
        {
            CalcFormula = count("BET FN Price Notif. Entry" where("Location Code" = field("Location Filter"),
                                                               Status = const(Open),
                                                               "Reduction Date" = field("Reduction Date Filter")));
            Caption = 'Open Price Notifications';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of open price notifications.';
        }
        field(99; "Completed Price Notifications"; Integer)
        {
            CalcFormula = count("BET FN Price Notif. Entry" where("Location Code" = field("Location Filter"),
                                                               Status = const(Completed),
                                                               "Reduction Date" = field("Reduction Date Filter")));
            Caption = 'Completed Price Notifications';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of completed price notifications.';
        }
        field(100; "Whse. Rcpts. All"; Integer)
        {
            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("Location Filter")));
            Caption = 'Receipts - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of warehouse receipts for your store (location).';
        }
        field(102; "Trans. Ords. from Item Rqsts"; Integer)
        {
            CalcFormula = count("Transfer Header" where("Transfer-to Code" = field("Location Filter"),
                                                        "BET FN Source Type" = const(Database::"BET FN Item Request Header"),
                                                         Status = filter(Released)));
            Caption = 'Transfer Orders - Item Requests';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of transfer orders from an item request for your store (location).';
        }
        field(103; "Scan Checks WR All"; Integer)
        {
            CalcFormula = count("BET FN Scan Check Header" where("Document Location Code" = field("Location Filter"),
                                                                "Source Type" = const(Database::"Warehouse Receipt Header"),
                                                                "Scan Finished" = const(false)));
            Caption = 'Scan Checks WR - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a warehouse receipt.';
        }
        field(104; "Scan Checks WR from PurchOrd"; Integer)
        {
            CalcFormula = count("BET FN Scan Check Header" where("Document Location Code" = field("Location Filter"),
                                                                "Source Type" = const(Database::"Warehouse Receipt Header"),
                                                                "Origin Source Type" = const(Database::"Purchase Line"),
                                                                "Scan Finished" = const(false)));
            Caption = 'Scan Checks WR - Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a warehouse receipt for a purchase order.';
        }
        field(105; "Scan Checks WR from TransOrd"; Integer)
        {
            CalcFormula = count("BET FN Scan Check Header" where("Document Location Code" = field("Location Filter"),
                                                                "Source Type" = const(Database::"Warehouse Receipt Header"),
                                                                "Origin Source Type" = const(Database::"Transfer Line"),
                                                                "Scan Finished" = const(false)));
            Caption = 'Scan Checks WR - Transfer Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a warehouse receipt for a transfer order';
        }
        field(106; "Scan Checks WR from Item Rqst"; Integer)
        {
            CalcFormula = count("BET FN Scan Check Header" where("Document Location Code" = field("Location Filter"),
                                                                "Source Type" = const(Database::"Warehouse Receipt Header"),
                                                                "Origin Source Type" = const(Database::"Transfer Line"),
                                                                "Origin Source Type2" = const("Item Request"),
                                                                "Scan Finished" = const(false)));
            Caption = 'Scan Checks WR - Item Requests';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a warehouse receipt for a transfer order and the trasnfer order was created by an item request.';
        }
        field(107; "Scan Checks TO All"; Integer)
        {
            CalcFormula = count("BET FN Scan Check Header" where("Document Location Code" = field("Location Filter"),
                                                                "Source Type" = const(Database::"Transfer Header"),
                                                                "Scan Finished" = const(false),
                                                                "Scan Check Process Type" = const(Shipment)));
            Caption = 'Transfer Order Scans - To Ship';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of scan documents from your store (location). The scan documents are based on a transfer order.';
        }
        field(2; "Scan Checks TO All Receive"; Integer)
        {
            CalcFormula = count("BET FN Scan Check Header" where("New Document Location Code" = field("Location Filter"),
                                                                "Source Type" = const(Database::"Transfer Header"),
                                                                "Scan Finished" = const(false),
                                                                "Scan Check Process Type" = const(Receive)));
            Caption = 'Transfer Order Scans - To Receive';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of scan documents for your store (location). The scan documents are based on a transfer order.';
        }
        field(108; "Scan Checks TO from Item Rqst"; Integer)
        {
            CalcFormula = count("BET FN Scan Check Header" where("Document Location Code" = field("Location Filter"),
                                                                "Source Type" = const(Database::"Transfer Header"),
                                                                "Origin Source Type" = const(Database::"BET FN Item Request Header"),
                                                                "Scan Finished" = const(false),
                                                                "Scan Check Process Type" = const(Shipment)));
            Caption = 'Scan Checks TO - Item Requests';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of scan documents created from an item requests for your store (location). The scan documents are based on a transfer order. The transfer order has been created by an item request.';
        }
        #region posted documents
        field(110; "Posted Whse. Receipts"; Integer)
        {
            Caption = 'Posted Whse. Receipts';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Posted Whse. Receipt Header" where("Location Code" = field("Location Filter")));
            ToolTip = 'Specifies the value of the Posted Whse. Receipts field.';
        }
        field(111; "Posted Trnsfr Shipments"; Integer)
        {
            Caption = 'Posted Transfer Shipments';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Transfer Shipment Header" where("Transfer-from Code" = field("Location Filter")));
            ToolTip = 'Specifies the value of the Posted Transfer Shipments field.';
        }
        field(112; "Posted Trnsfr Receipts"; Integer)
        {
            Caption = 'Posted Transfer Receipts';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Transfer Receipt Header" where("Transfer-to Code" = field("Location Filter")));
            ToolTip = 'Specifies the value of the Posted Transfer Receipts field.';
        }
        field(58; "Price Management - Posted"; Integer)
        {
            Caption = 'Price Management - Posted';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("BET FN Posted Price Mgt Header");
            BlankZero = true;
            ToolTip = 'Specifies the amount of posted prices.';
        }
        #endregion posted documents
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

