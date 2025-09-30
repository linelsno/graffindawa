namespace missy.missy;
using Microsoft.Foundation.Address;

codeunit 80000 "APPLICATIONS MANAGEMENT"
{
var
    Countries: Record "Country/Region";

    procedure GetCountryCode(CountryCode: Code[20])ReturnValue: Text[400];
    begin
        Countries.Reset();
        Countries.SetRange(Code, CountryCode);
        if Countries.FindFirst() then
        begin
           ReturnValue := Countries.Name;
        end;

    end;

var
    Counties: Record Counties;

    procedure GetCountyName(CountyName: Code[25])ReturnValue: Text[350];
    begin
        Counties.Reset();
        Counties.SetRange(Code, CountyName);
        if Counties.FindFirst() then
        begin
            ReturnValue := Counties."County Name";
        end;
    end;
}
