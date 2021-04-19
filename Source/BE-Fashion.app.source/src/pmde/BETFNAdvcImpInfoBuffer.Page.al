/// <summary>
/// [pmde]
/// </summary>
page 5407735 "BET FN Advc Imp Info Buffer"
{
    Caption = 'Advice Import Informations';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Advc Info Buffer MDE";
    SourceTableTemporary = true;
    SourceTableView = SORTING("Expected Receipt Date");

    layout
    {
        // area(content)
        // {
        //     repeater(Group)
        //     {
        //         Editable = false;
        //         FreezeColumn = Quantity;
        //         IndentationColumn = Identation;
        //         ShowAsTree = true;
        //         field(Identation; Identation)
        //         {
        //             Visible = false;
        //             ApplicationArea = All;
        //         }
        //         field("Source Type"; "Source Type")
        //         {
        //             Style = Strong;
        //             StyleExpr = TRUE;
        //             Visible = false;
        //             ApplicationArea = All;
        //         }
        //         field("Source Type Description Int."; "Source Type Description Int.")
        //         {
        //             Style = Strong;
        //             StyleExpr = TRUE;
        //             Visible = false;
        //             ApplicationArea = All;
        //         }
        //         field("Source Type Description"; "Source Type Description")
        //         {
        //             Style = Strong;
        //             StyleExpr = TRUE;
        //             ApplicationArea = All;
        //         }
        //         field("Source No."; "Source No.")
        //         {
        //             Style = Strong;
        //             StyleExpr = TRUE;
        //             ApplicationArea = All;
        //         }
        //         field("Order No. (First)"; "Order No. (First)")
        //         {
        //             Style = Strong;
        //             StyleExpr = TRUE;
        //             ApplicationArea = All;
        //         }
        //         field("Buy-from Vendor No."; "Buy-from Vendor No.")
        //         {
        //             Style = Strong;
        //             StyleExpr = TRUE;
        //             ApplicationArea = All;
        //         }
        //         field("Buy-from Vendor Name"; "Buy-from Vendor Name")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
        //         {
        //             StyleExpr = DateStyleExpr_G;
        //             ApplicationArea = All;
        //         }
        //         field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
        //         {
        //             StyleExpr = DateStyleExpr_G;
        //             ApplicationArea = All;
        //         }
        //         field("Expected Receipt Date"; "Expected Receipt Date")
        //         {
        //             StyleExpr = DateStyleExpr_G;
        //             ApplicationArea = All;
        //         }
        //         field(Quantity; Quantity)
        //         {
        //             StyleExpr = DateStyleExpr_G;
        //             ApplicationArea = All;
        //         }
        //         field("Location Code"; "Location Code")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Location Name"; "Location Name")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Target Location Code"; "Target Location Code")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Target Location Name"; "Target Location Name")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Item No."; "Item No.")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Item No. 2"; "Item No. 2")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Item Description"; "Item Description")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Item Category Code"; "Item Category Code")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Item Category Description"; "Item Category Description")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Main Waregroup"; "Main Waregroup")
        //         {
        //             Visible = false;
        //             ApplicationArea = All;
        //         }
        //         field("Main Waregroup Description"; "Main Waregroup Description")
        //         {
        //             Visible = false;
        //             ApplicationArea = All;
        //         }
        //         field(Division; Division)
        //         {
        //             Visible = false;
        //             ApplicationArea = All;
        //         }
        //         field("Division Description"; "Division Description")
        //         {
        //             Visible = false;
        //             ApplicationArea = All;
        //         }
        //         field(Colour; Colour)
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Colour Description"; "Colour Description")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Transport Method"; "Transport Method")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Transport Method Desc."; "Transport Method Desc.")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Shipping Agent Code"; "Shipping Agent Code")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Shipping Agent Description"; "Shipping Agent Description")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Buy-from Country/Region Code"; "Buy-from Country/Region Code")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Purchaser Code"; "Purchaser Code")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Purchaser Name"; "Purchaser Name")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Order Type (variable)"; "Order Type (variable)")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Transport Reference"; "Transport Reference")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Port of Departure"; "Port of Departure")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Port of Arrival"; "Port of Arrival")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Bill of Lading No."; "Bill of Lading No.")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Container No."; "Container No.")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("No. of Boxes"; "No. of Boxes")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Type of shipment"; "Type of shipment")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Unit Volume"; "Unit Volume")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field(Weight; Weight)
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Customs Registration No."; "Customs Registration No.")
        //         {
        //             ApplicationArea = All;
        //         }
        //         field("Container Type"; "Container Type")
        //         {
        //             ApplicationArea = All;
        //         }
        //     }
        // }
    }

    // actions
    // {
    //     area(processing)
    //     {
    //         group("F&unctions")
    //         {
    //             Caption = 'F&unctions';
    //             action("Create Whs. Receipt")
    //             {
    //                 Caption = 'Create Whs. Receipt';
    //                 Image = CreateWhseLoc;
    //                 Promoted = true;
    //                 PromotedCategory = Process;

    //                 trigger OnAction()
    //                 var
    //                     PurchaseHeader_LT: Record "Purchase Header";
    //                     AdviceHeader_LT: Record "BET FN Advice Header";
    //                     FNPurchaseMgt_LC: Codeunit "BET FN Fashion Purchase Mgt";
    //                 begin

    //                     case "Source Type" of
    //                         DATABASE::"Purchase Header":
    //                             begin
    //                                 PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, "Source No.");
    //                                 Clear(FNPurchaseMgt_LC);
    //                                 FNPurchaseMgt_LC.CreateWhsReceiptFromPurchOrder(PurchaseHeader_LT, true);

    //                             end;

    //                         DATABASE::"BET FN Advice Header":
    //                             begin
    //                                 AdviceHeader_LT.Get("Source No.");
    //                                 Clear(FNPurchaseMgt_LC);
    //                                 FNPurchaseMgt_LC.CreateWhsReceiptFromAdviceOrder(AdviceHeader_LT, true);
    //                             end;

    //                     end;
    //                 end;
    //             }
    //             action("Physical Whse. Receipt")
    //             {
    //                 Caption = 'Physical Whse. Receipt';
    //                 Image = Calculate;
    //                 //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
    //                 //PromotedCategory = Process;

    //                 trigger OnAction()
    //                 var
    //                     AdviceInformationBufferMDE_LTT: Record "BET FN Advc Info Buffer MDE" temporary;
    //                 begin
    //                     //CreateAndShowBufferForPurchaseOrdersAndAdvicesReturn(Rec,TRUE);
    //                 end;
    //             }
    //         }
    //     }
    //     area(navigation)
    //     {
    //         action("Open Document")
    //         {
    //             Caption = 'Open Document';
    //             Image = View;
    //             Promoted = true;
    //             PromotedCategory = Process;
    //             PromotedIsBig = true;

    //             trigger OnAction()
    //             begin
    //                 OpenDocument;
    //             end;
    //         }
    //     }
    // }

    // trigger OnAfterGetRecord()
    // begin
    //     if "Expected Receipt Date" < CalcDate(Text001_G, WorkDate) then
    //         DateStyleExpr_G := 'Attention'
    //     else
    //         DateStyleExpr_G := 'Favorable'
    // end;

    // var
    //     DateStyleExpr_G: Text;
    //     Text001_G: Label '-5d';

    // procedure SetRecords(var AdviceInformationBuffer_PTT: Record "BET FN Advc Info Buffer MDE" temporary)
    // begin
    //     if AdviceInformationBuffer_PTT.FindSet then begin
    //         repeat
    //             Rec := AdviceInformationBuffer_PTT;
    //             Insert;
    //         until AdviceInformationBuffer_PTT.Next = 0;
    //     end;
    // end;
}

