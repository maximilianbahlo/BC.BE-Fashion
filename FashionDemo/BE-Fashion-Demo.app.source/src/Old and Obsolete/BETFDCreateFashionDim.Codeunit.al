#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594457 "BET FD Create Fashion Dim"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateFashionDimensions();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo dimensions
    /// </summary>
    /// <param name="BETFNFashionDimensions"></param>
    /// <param name="FNDimCode"></param>
    /// <param name="FNDimName"></param>
    /// <param name="FNDimCodeCaption"></param>
    /// <param name="FNDimFilterCaption"></param>
    local procedure CreateFashionDimension(var BETFNFashionDimensions: Record "BET FN Fashion Dimensions"; FNDimCode: Code[20]; FNDimName: Text[30]; FNDimCodeCaption: Text[30]; FNDimFilterCaption: Text[30])
    begin
        BETFNFashionDimensions.Init();
        BETFNFashionDimensions.Validate(Code, FNDimCode);
        BETFNFashionDimensions.Name := FNDimName;
        BETFNFashionDimensions."Code Caption" := FNDimCodeCaption;
        BETFNFashionDimensions."Filter Caption" := FNDimFilterCaption;
        BETFNFashionDimensions.Insert(true);
    end;

    /// <summary>
    /// Creates fashion dimensions 1-7
    /// </summary>
    local procedure CreateFashionDimensions(FNDimID: Integer; FNDimCode: Code[20]; FNDimDesc: Text[50])
    var
        BETFNFashionDimension1: Record "BET FN Fashion Dimension 1";
        BETFNFashionDimension2: Record "BET FN Fashion Dimension 2";
        BETFNFashionDimension3: Record "BET FN Fashion Dimension 3";
        BETFNFashionDimension4: Record "BET FN Fashion Dimension 4";
        BETFNFashionDimension5: Record "BET FN Fashion Dimension 5";
        BETFNFashionDimension6: Record "BET FN Fashion Dimension 6";
        BETFNFashionDimension7: Record "BET FN Fashion Dimension 7";
    begin
        case
            FNDimID of
            1:
                begin
                    if BETFNFashionDimension1.Get(FNDimCode) then
                        BETFNFashionDimension1.Delete(true);

                    BETFNFashionDimension1.Init();
                    BETFNFashionDimension1.Code := FNDimCode;
                    BETFNFashionDimension1.Description := FNDimDesc;
                    BETFNFashionDimension1.Insert(true);
                end;
            2:
                begin
                    if BETFNFashionDimension2.Get(FNDimCode) then
                        BETFNFashionDimension2.Delete(true);

                    BETFNFashionDimension2.Init();
                    BETFNFashionDimension2.Code := FNDimCode;
                    BETFNFashionDimension2.Description := FNDimDesc;
                    BETFNFashionDimension2.Insert(true);
                end;
            3:
                begin
                    if BETFNFashionDimension3.Get(FNDimCode) then
                        BETFNFashionDimension3.Delete(true);

                    BETFNFashionDimension3.Init();
                    BETFNFashionDimension3.Code := FNDimCode;
                    BETFNFashionDimension3.Description := FNDimDesc;
                    BETFNFashionDimension3.Insert(true);
                end;
            4:
                begin
                    if BETFNFashionDimension4.Get(FNDimCode) then
                        BETFNFashionDimension4.Delete(true);

                    BETFNFashionDimension4.Init();
                    BETFNFashionDimension4.Code := FNDimCode;
                    BETFNFashionDimension4.Description := FNDimDesc;
                    BETFNFashionDimension4.Insert(true);
                end;
            5:
                begin
                    if BETFNFashionDimension5.Get(FNDimCode) then
                        BETFNFashionDimension5.Delete(true);

                    BETFNFashionDimension5.Init();
                    BETFNFashionDimension5.Code := FNDimCode;
                    BETFNFashionDimension5.Description := FNDimDesc;
                    BETFNFashionDimension5.Insert(true);
                end;
            6:
                begin
                    if BETFNFashionDimension6.Get(FNDimCode) then
                        BETFNFashionDimension6.Delete(true);

                    BETFNFashionDimension6.Init();
                    BETFNFashionDimension6.Code := FNDimCode;
                    BETFNFashionDimension6.Description := FNDimDesc;
                    BETFNFashionDimension6.Insert(true);
                end;
            7:
                begin
                    if BETFNFashionDimension7.Get(FNDimCode) then
                        BETFNFashionDimension7.Delete(true);

                    BETFNFashionDimension7.Init();
                    BETFNFashionDimension7.Code := FNDimCode;
                    BETFNFashionDimension7.Description := FNDimDesc;
                    BETFNFashionDimension7.Insert(true);
                end;
        end;
    end;

    /// <summary>
    /// Creates fashion dimensions
    /// </summary>
    local procedure CreateFashionDimensions()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNFashionDimensions: Record "BET FN Fashion Dimensions";
    begin
        if BETFNFashionSetup.Get() then begin
            BETFNFashionSetup.FDim1 := 'KF';
            BETFNFashionSetup.FDim2 := 'AL';
            BETFNFashionSetup.FDim3 := 'PF';
            BETFNFashionSetup.FDim4 := 'HF';
            BETFNFashionSetup.FDim5 := 'AS';
            BETFNFashionSetup.FDim6 := 'SO';
            BETFNFashionSetup.FDim7 := 'FU';
            BETFNFashionSetup.Modify();
        end;

        Clear(BETFNFashionDimensions);
        CreateFashionDimension(BETFNFashionDimensions, 'KF', 'Collar shape', 'Collar shape Code', 'Collar shape Filter');
        CreateFashionDimensions(1, 'BD', 'Button Down');
        CreateFashionDimensions(1, 'KENT', 'Kent');
        CreateFashionDimensions(1, 'RV', 'Lapel');
        CreateFashionDimensions(1, 'STEH', 'Stand-up');
        CreateFashionDimensions(1, 'VN', 'V-Neck');

        Clear(BETFNFashionDimensions);
        CreateFashionDimension(BETFNFashionDimensions, 'AL', 'Sleeve length', 'Sleeve length Code', 'Sleeve length Filter');
        CreateFashionDimensions(2, 'HA', 'Half sleeves');
        CreateFashionDimensions(2, 'KA', 'Short sleeve');
        CreateFashionDimensions(2, 'LA', 'Long sleeve');
        CreateFashionDimensions(2, 'OA', 'Without sleeves');

        Clear(BETFNFashionDimensions);
        CreateFashionDimension(BETFNFashionDimensions, 'PF', 'Fit', 'Fit Code', 'Fit Filter');
        CreateFashionDimensions(3, 'COMFORT', 'Comfort Fit');
        CreateFashionDimensions(3, 'LOOSE', 'Loose Fit');
        CreateFashionDimensions(3, 'MODERN', 'Modern Fit');
        CreateFashionDimensions(3, 'REGULAR', 'Regular Fit');
        CreateFashionDimensions(3, 'SLIM', 'Slim Fit');

        Clear(BETFNFashionDimensions);
        CreateFashionDimension(BETFNFashionDimensions, 'HF', 'Pants shape', 'Pants shape Code', 'Pants shape Filter');
        CreateFashionDimensions(4, '10', 'Regular Fit');
        CreateFashionDimensions(4, '11', 'Straight Fit');
        CreateFashionDimensions(4, '12', 'Slim Fit');
        CreateFashionDimensions(4, '13', 'Bootcut');
        CreateFashionDimensions(4, '21', 'High Waist');
        CreateFashionDimensions(4, '22', 'Low Waist');

        Clear(BETFNFashionDimensions);
        CreateFashionDimension(BETFNFashionDimensions, 'AS', 'Heel height', 'Heel height Code', 'Heel height Filter');
        CreateFashionDimensions(5, '2 CM', '2 CM');
        CreateFashionDimensions(5, '3 CM', '3 CM');
        CreateFashionDimensions(5, '4 CM', '4 CM');
        CreateFashionDimensions(5, '5 CM', '5 CM');
        CreateFashionDimensions(5, '6 CM', '6 CM');
        CreateFashionDimensions(5, '7 CM', '7 CM');

        Clear(BETFNFashionDimensions);
        CreateFashionDimension(BETFNFashionDimensions, 'SO', 'Soles', 'Soles Code', 'Soles Filter');
        CreateFashionDimensions(6, '01', 'Leather sole');
        CreateFashionDimensions(6, '02', 'Faux leather sole');
        CreateFashionDimensions(6, '03', 'Rubber sole');

        Clear(BETFNFashionDimensions);
        CreateFashionDimension(BETFNFashionDimensions, 'FU', 'Lining', 'Lining Code', 'Lining Filter');
        CreateFashionDimensions(7, '01', 'Suede');
        CreateFashionDimensions(7, '02', 'Cowhide');
        CreateFashionDimensions(7, '03', 'Textil, breathable');
        CreateFashionDimensions(7, '04', 'Jersey');
    end;
}