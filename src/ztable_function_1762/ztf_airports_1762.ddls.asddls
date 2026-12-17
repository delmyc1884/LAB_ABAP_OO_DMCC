@EndUserText.label: 'Table Function Aeropuertos CRUZ'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@ClientHandling.type: #CLIENT_DEPENDENT

define table function ZTF_AIRPORTS_1762

with parameters

    @Environment.systemField: #CLIENT
    pClient : abap.clnt,
    pCity   : /dmo/city

returns
{
    key client     : abap.clnt;
    key airport_id : /dmo/airport_id;
        name       : /dmo/airport_name;
        city       : /dmo/city;
        country    : land1;
}

implemented by method
    ZCL_AMDP_AIRPORT_1762=>GET_AIRPORTS;
