/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
report 5232728 "BET FN Shpg Agt Lbl UPS"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ShipAgentLabelUPS.rdlc';
    Caption = 'UPS Shipping Label';
    UseRequestPage = false;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    dataset
    {
        dataitem(TempBlob; "Tenant Media")
        {
            // DataItemTableView = SORTING("Primary Key") WHERE("Primary Key" = CONST(1));
            DataItemTableView = SORTING(ID);
            MaxIteration = 1;
            column(Blob_TempBlob; TempBlob.Content)
            {
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    procedure SetLabelImage(ImagePath_P: Text)
    var
        ImageFile_L: File;
        InStream_L: InStream;
        OutStream_L: OutStream;
        UPSShipmentLabelFileNotFoundErr: Label 'UPS Shipment Label File not found.\\%1', Comment = '%1';
    begin
        // #if ONPREM
        //         if Exists(ImagePath_P) then begin
        //             ImageFile_L.Open(ImagePath_P);
        //             ImageFile_L.CreateInStream(InStream_L);

        //             TempBlob.Reset();
        //             TempBlob.DeleteAll();
        //             TempBlob.Init();
        //             // TempBlob."Primary Key" := 1;
        //             // TempBlob.Blob.CreateOutStream(OutStream_L);
        //             TempBlob.Content.CreateOutStream(OutStream_L);
        //             CopyStream(OutStream_L, InStream_L);
        //             TempBlob.Insert();

        //             ImageFile_L.Close();
        //         end else
        //             Error(UPSShipmentLabelFileNotFoundErr, ImagePath_P);
        // #endif
    end;
}

