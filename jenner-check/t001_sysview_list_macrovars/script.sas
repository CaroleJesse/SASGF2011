*Customized the list of SYS Views of interest.  ALL CAPS for view names.;
DATA sysviewlist;
format view_name $varying50.;
input view_name $;
/* example list of view names */
cards;
USER_ROLE_PRIVS
ALL_CONS_COLUMNS
ALL_IND_EXPRESSIONS
;
RUN;

*Auto-generate macro variables used to loop the listing.;
DATA _null_;
 set sysviewlist end=eof; 
 call symputx("vname"||cats(put(_N_,3.)), view_name);
 if eof then call symputx("nviews",_N_);
RUN;

%put NVIEWS=&nviews;
%put VNAME1=&vname1 VNAME2=&vname2 VNAME3=&vname3;
