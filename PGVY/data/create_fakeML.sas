%let nObs = 1000000;
%let nContIn = 40;
%let nClassIn = 5;
%let maxLevs = 5;

data fakedata;
	array xIn{&nContIn};
	array cIn{&nClassIn};
	drop i j sign nLevs xBeta expXBeta logitXBeta;
	call streaminit(10);

	do i=1 to &nObs;
		sign=-1;
		xBeta=0;

		do j=1 to dim(xIn);
			xIn{j}=ranuni(1);
			xBeta=xBeta + j*sign*xIn{j};
			sign=-sign;
		end;


		xSubtle=ranuni(1);
		xTiny=ranuni(1);
		xBeta=xBeta + 0.1*xSubtle + 0.05*xTiny;

		do j=1 to dim(cIn);
			nLevs=min(1+j, &maxlevs);
			cIn{j}=1+int(ranuni(1)*nLevs);
			xBeta=xBeta + j*sign*(cIn{j}-nLevs/2);
			sign=-sign;
		end;

		expXBeta=exp(xBeta/20);
		yPoisson=ranpoi(1, expXBeta);
		yNormal=xBeta + 10*rannor(1);
		logitXBeta=expXBeta/(1+expXBeta);

		if ranuni(1) < logitXBeta then
			yBinary=0;
		else
			yBinary=1;
		output;
	end;
run;

proc sql;
	select count(*) as 'Total Rows'n format=comma16.
		from work.fakedata;
quit;

proc print data=work.fakedata(obs=10);
run;