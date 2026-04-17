/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407508 "BET FN Scanpage Create Package"
{
    Caption = 'Scanpage Create Package';
    PageType = CardPart;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Package Header" = r,
                      tabledata "Warehouse Shipment Header" = r;

    layout
    {
        area(Content)
        {
            group(ScanFrame_N)
            {
                Caption = 'Ceate Package';
                field(InputWS_N; WhsShipNo_G)
                {
                    ToolTip = 'Specifies the InputWS_N.';
                    Caption = 'Input WS-No.';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Clear(WarehouseShipmentHeader_GT);
                        if Page.RunModal(0, WarehouseShipmentHeader_GT) = Action::LookupOK then begin
                            WhsShipNo_G := WarehouseShipmentHeader_GT."No.";
                            CreatePackage();
                        end;
                    end;

                    trigger OnValidate()
                    var
                        WhseShipOrFixBoxDoesNotExistErr: Label 'Whs. Shipment or fix box with no. %1 does not exist.', Comment = '%1';
                    begin
                        if not WarehouseShipmentHeader_GT.Get(WhsShipNo_G) then begin
                            WarehouseShipmentHeader_GT.Reset();
                            WarehouseShipmentHeader_GT.SetRange("No.", WhsShipNo_G);
                            if not WarehouseShipmentHeader_GT.Find('-') and (WarehouseShipmentHeader_GT.Next() = 0) then
                                Error(WhseShipOrFixBoxDoesNotExistErr, WhsShipNo_G);
                        end;

                        CreatePackage();

                        CurrPage.Close();
                    end;
                }
            }
        }
    }

    actions
    {
    }

    var
        PackageHeader_GT: Record "BET FN Package Header";
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        LogisticMgt_GC: Codeunit "BET FN General Scan Mgt";
        WhsShipNo_G: Code[20];

    /// <summary>
    /// CreatePackage.
    /// </summary>
    procedure CreatePackage()
    begin
        Clear(PackageHeader_GT);
        PackageHeader_GT."No." := LogisticMgt_GC.CreatePackageHeader(WarehouseShipmentHeader_GT, '');
        PackageHeader_GT.Find();
        PackageHeader_GT.SetRecFilter();
        Commit(); // persist the posted changes before printing the document

        PackageHeader_GT.PrintDefaultLabel(PackageHeader_GT, false);
        WhsShipNo_G := '';
    end;
}

