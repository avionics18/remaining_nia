% This function draw the benchmark functions

function func_plot(func_name)
x=-100:1:100; y=x; %[-100,100]      

L=length(x);
f=[];
z = zeros(1,18);
for i=1:L
    for j=1:L
          X =[x(i),y(j),z];
          % f(i,j)=fhd([x(i),y(j)]);
          f(i,j)=cec22_func(X', func_name);
   
    end
end

surfc(x,y,f,'LineStyle','none');

% mesh(x,y,f);
end

