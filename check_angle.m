function [low_angle] = check_angle(coordinates_array)
%if first iteration check for angles

MINIMUM_ANGLE = evalin('base','angle_threshold');
low_angle=0;
points = zeros(size(coordinates_array,1)/2,2);
for i=1:size(points,1)
    points(i,1)=coordinates_array((2*i)-1);
    points(i,2)=coordinates_array(2*i);
end
for ii = 2:size(points,1)-1
    if low_angle==0
    %v1=[points(ii,1)-points(ii-1,1),points(ii,2)-points(ii-1,2)];
    %v1=normalize(v1)
    %v2=[points(ii+1,1)-points(ii,1),points(ii+1,2)-points(ii,2)];
    %v2=normalize(v2)
    %ang1=atand(v1(2)/v1(1))
    %ang2=atand(v2(2)/v2(1))
    %ang=abs(ang2-ang1)
    %if ang>180
    %    ang=360-ang
    %end
    %if ang<MINIMUM_ANGLE
    %    low_angle=1;
    %end
        v1=[points(ii-1,1)-points(ii,1),points(ii-1,2)-points(ii,2)];                    
        v2=[points(ii+1,1)-points(ii,1),points(ii+1,2)-points(ii,2)];
        [ang1,~]=cart2pol(v1(1),v1(2));
        [ang2,~]=cart2pol(v2(1),v2(2));
        ang1=rad2deg(ang1);
        ang2=rad2deg(ang2);
                    
        ang=abs(ang2-ang1);
        if ang>180
            ang=360-ang;
        end
        if ang<MINIMUM_ANGLE
            low_angle=1
            return
        end
    end
end

end
