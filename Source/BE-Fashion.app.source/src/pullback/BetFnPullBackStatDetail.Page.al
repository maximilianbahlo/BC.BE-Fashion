/// <summary>
/// [pullback]
/// </summary>
page 5594108 "BET FN Pull Back Stat. Detail"
{
    Caption = 'Pull Back Statistic Detail';
    PageType = ListPart;
    SourceTable = "BET FN Pull Back Scan Request";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(DocumentNo; Rec."Document No.")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document No..';
                }
                field(FromLocationCode; Rec."From Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(FromLocationName; Rec."From Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From Location Name.';
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To Location Code.';
                }
                field(ToLocationName; Rec."To Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To Location Name.';
                }
                field(QuantityCalculated; Rec."Quantity Calculated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity Calculated.';
                }
                field(RequestCreatedUser; Rec."Request Created User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Request Created User.';
                }
                field(RequestCreatedDate; Rec."Request Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Request Created Date.';
                }
                field(RequestCreatedTime; Rec."Request Created Time")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Request Created Time.';
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Requestlist Printed.';
                }
                field(ScanStarted; Rec."Scan Started")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Started.';
                }
                field(ScanStartedFromUser; Rec."Scan Started from User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Started from User.';
                }
                field(ScanStartedDate; Rec."Scan Started Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Started Date.';
                }
                field(ScanStartedTime; Rec."Scan Started Time")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Started Time.';
                }
                field(ScanFinished; Rec."Scan Finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Finished.';
                }
                field(ScanFinishedFromUser; Rec."Scan Finished from User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Finished from User.';
                }
                field(ScanFinishedDate; Rec."Scan Finished Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Finished Date.';
                }
                field(ScanFinishedTime; Rec."Scan Finished Time")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Finished Time.';
                }
                field(DocumentFinished; Rec."Document Finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document Finished.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        TempPullBackScanRequest_GTT.Copy(Rec);
        Found_L := TempPullBackScanRequest_GTT.Find(Which);
        Rec := TempPullBackScanRequest_GTT;
        exit(Found_L);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        TempPullBackScanRequest_GTT.Copy(Rec);
        ResultSteps_L := TempPullBackScanRequest_GTT.Next(Steps);
        Rec := TempPullBackScanRequest_GTT;
        exit(ResultSteps_L);
    end;

    var
        TempPullBackScanRequest_GTT: Record "BET FN Pull Back Scan Request" temporary;

    procedure CalculateValues(PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
        PullBackSKUPerLocation_LT: Record "BET FN Pull Back SKU per Loc.";
    begin
        PullBackHeader_PT.Get(PullBackHeader_PT."No.");

        PullBackScanRequest_LT.Reset();
        PullBackScanRequest_LT.SetRange("Document No.", PullBackHeader_PT."No.");
        if PullBackScanRequest_LT.Find('-') then
            repeat
                TempPullBackScanRequest_GTT.Init();
                TempPullBackScanRequest_GTT.TransferFields(PullBackScanRequest_LT);
                TempPullBackScanRequest_GTT.Insert();

                PullBackSKUPerLocation_LT.Reset();
                PullBackSKUPerLocation_LT.SetCurrentKey("Document No.", "From Location Code");
                PullBackSKUPerLocation_LT.SetRange("Document No.", PullBackHeader_PT."No.");
                PullBackSKUPerLocation_LT.SetRange("From Location Code", PullBackScanRequest_LT."From Location Code");
                PullBackSKUPerLocation_LT.CalcSums("Inventory Quantity");

                TempPullBackScanRequest_GTT."Quantity Calculated" := PullBackSKUPerLocation_LT."Inventory Quantity";
                /*
                        //Menge aus Paketen
                        if PullBackHeader_PT."Pull Back to Location" <> '' then begin
                            PackageLine_LT.Reset();
                            PackageLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.", "Item No.",
                                                                  "Variant Code", "To Location Code", "From Location Code", "PostedWhs. Shipment No.", Colour, "Shipment Posted");
                            PackageLine_LT.SetRange("From Location Code", PullBackScanRequest_GTT."From Location Code");
                            PackageLine_LT.SetRange("To Location Code", PullBackScanRequest_GTT."To Location Code");
                            PackageLine_LT.SetRange("Source Type", 61330);
                            PackageLine_LT.SetRange("Source No.", PullBackScanRequest_GTT."Document No.");
                            PackageLine_LT.CalcSums(Quantity);
                            PullBackScanRequest_GTT."Quantity Picked" := PackageLine_LT.Quantity;
                        end else begin
                            //Menge aus UA-Zeilen
                            TransferShipmentLine_LT.Reset();
                            TransferShipmentLine_LT.SetCurrentKey("Created from Pull Back Doc. No", "Transfer-from Code", "Transfer-to Code");
                            TransferShipmentLine_LT.SetRange("Transfer-from Code", PullBackScanRequest_GTT."From Location Code");
                            TransferShipmentLine_LT.SetRange("Transfer-to Code", PullBackScanRequest_GTT."To Location Code");
                            TransferShipmentLine_LT.SetRange("Created from Pull Back Doc. No", PullBackScanRequest_GTT."Document No.");
                            TransferShipmentLine_LT.CalcSums(Quantity);
                            PullBackScanRequest_GTT."Quantity Picked" := TransferShipmentLine_LT.Quantity;
                        end;
                */
                TempPullBackScanRequest_GTT.Modify();
            until PullBackScanRequest_LT.Next() = 0;
        TempPullBackScanRequest_GTT.Reset();
    end;

    procedure UpdatePage()
    begin
        CurrPage.Update();
    end;

    procedure GetValues(var PullBackScanRequest_PT: Record "BET FN Pull Back Scan Request")
    begin
        TempPullBackScanRequest_GTT.Reset();
        PullBackScanRequest_PT.Copy(TempPullBackScanRequest_GTT, true);
    end;
}

