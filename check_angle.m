function [low_angle] = check_angle(points, threshold)
%if first iteration check for angles

MINIMUM_ANGLE = threshold;
low_angle=0;
for ii = 2:size(points,1)-1
    if low_angle==0
    v1=[points(ii,1)-points(ii-1,1),points(ii,2)-points(ii-1,2)];
    v1=normalize(v1)
    v2=[points(ii+1,1)-points(ii,1),points(ii+1,2)-points(ii,2)];
    v2=normalize(v2)
    ang1=atand(v1(2)/v1(1))
    ang2=atand(v2(2)/v2(1))
    ang=abs(ang2-ang1)
    if ang>180
        ang=360-ang
    end
    if ang<MINIMUM_ANGLE
        low_angle=1;
    end
    end
end

end
