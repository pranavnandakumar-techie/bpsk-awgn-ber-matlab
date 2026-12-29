x=[-1,1];
l=100000;
A=0:0.25:3; %This is the signal amplifier
for i=1:l
    pos=randi(numel(x));
    sig(i)=x(pos);   
end
noise = randn(1, l);
for a=1:length(A)
    r=A(a)*sig+noise;
    det=zeros(1,l);
    for k=1:l
        if(r(k)>0)
            det(k)=1;
        else
            det(k)=-1;
        end
    end
    mismatch=0;
    for i=1:l
        if(sig(i)~=det(i))
            mismatch=mismatch+1;
        end
    end
    BER(a)=mismatch/l;  %BER is called Bit Error Rate
end
BER_theory=0.5*erfc(A/sqrt(2));
semilogy(A,BER,'o','MarkerSize',8);
hold on;
semilogy(A,BER_theory,'-');
hold off;
legend("Simulation", "Theory");
title("BER vs Signal Amplitude");
xlabel("Signal amplitude A");
ylabel("Bit Error Rate (BER)");