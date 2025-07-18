function y= generate_path(x,timeStamps)
x;
assignin('base','points',x);
row=1;
points=zeros(4,2);
for input_idx=1:length(x)
    if rem(input_idx,2)==0 
        points(row,2)=x(input_idx);
        row=row+1;
    else
        points(row,1)=x(input_idx);
    end
end

[tiles,land]=line_patches1(points);
lines2wrl1(tiles,land,points(1,1:2));

     % for outer=1:(length(points(:,1))-3)
     %    xi1=points(outer,1);
     %    yi1=points(outer,2);
     %    xf1=points(outer+1,1);
     %    yf1=points(outer+1,2);
     %    A=zeros(2,2);
     %    b=zeros(2,1);
     %    A(1,1)=xf1-xi1;
     %    A(2,1)=yf1-yi1;
     %    for inner=(outer+2):(length(points(:,1))-1)
     %       intersect= false
     %       xi2=points(inner,1);
     %       yi2=points(inner,2);
     %       xf2=points(inner+1,1);
     %       yf2=points(inner+1,2);
     %       A(1,2)=xi2-xf2;
     %       A(2,2)=yi2-yf2;
     %       b(1,1)=xi2-xi1;
     %       b(2,1)=yi2-yi1;
     %       if det(A)~=0
     % 
     %            v=linsolve(A,b);
     %            u=v(1); 
     %            s=v(2); 
     % 
     %            if(u>=0 && u<=1 && s>=0 && s<=1 )
     %                intersect=true
     %            end
     %       end
     %    end
     %end
     %                if(inner+1==length(points(:,1)))
     %                points(inner+1,1)=xi2+(-0.7*s*A(1,2))+(0.2*A(1,2)/sqrt(pow2(A(1,2))+pow2(A(2,2))));
     %                points(inner+1,2)=yi2+(-0.7*s*A(2,2))+(0.2*A(2,2)/sqrt(pow2(A(1,2))+pow2(A(2,2))));
     %                else
     %                points(inner+1,1)=xi2+(-0.7*s*A(1,2));
     %                points(inner+1,2)=yi2+(-0.7*s*A(2,2));
     %                end
     %                assignin('base','points',x);%non sta aggiornando x ma assegnando x a points come sopra quindi da sistemare
     %            end
     %            %if(x > max(min(xi1, xf1), min(xi2, xf2)) ...
     %            %        && x < min(max(xi1, xf1), max(xi2, xf2)) ...
     %            %        && y > max(min(yi1, yf1), min(yi2, yf2)) ...
     %            %        && y < min(max(yi1, yf1), max(yi2, yf2)))
     %            %    intersect=true
     %            %end
     % 
     %       end
     % 
     %    end
     % 
     % end
    


points;
"=============================================="
%points=path_points;
[tiles,land]=line_patches1(points);
lines2wrl1(tiles,land,points(1,1:2));
%lines2wrl1(tiles,land,x(1:2))
%number=length(timestamps)
y=CustomInputSignal_FixedTime(x,timeStamps);
%y(number/2:number)=x(2);

end





function [tiles,land] = line_patches1(points)%,w)
            % extend coordinates
            w=0.1;
            ext_points=[];
            for jj=1:size(points,1)-1
                pt1=points(jj,1:2);
                pt2=points(jj+1,1:2);
                ext1=pt2-pt1;
                ext2=pt1-pt2;
                [theta1,~] = cart2pol(ext1(1),ext1(2));
                [theta2,~] = cart2pol(ext2(1),ext2(2));
                [x1,y1]=pol2cart(theta1,-(w/2));
                [x2,y2]=pol2cart(theta2,+(w/2));
                ext_points=[ext_points; pt1+[x1 y1]; pt2-[x2 y2]];
            end
            % calculate patch coordinate
            idx=1;
            for ii=1:2:size(ext_points,1)-1
                sub=ext_points(ii:ii+1,1:2);
                data_tan=diff(sub);
                data_tan = data_tan./sqrt(sum(data_tan.^2,2));
                data_norm = data_tan*[0 -1;1 0];
                delta = w/2;
                data_offset = data_norm*delta;
                data_offset(end+1,:) = data_offset(end,:);
                data_new = sub + data_offset;
                data_new2 = sub - data_offset;
                tiles(idx).x= [data_new2(1,1) data_new2(2,1) data_new(2,1) data_new(1,1)];
                tiles(idx).y= [data_new2(1,2) data_new2(2,2) data_new(2,2) data_new(1,2)];
                idx=idx+1;
            end
            % calculate landing center
            pt1=ext_points(end-1,1:2);
            pt2=ext_points(end,1:2);
            ext2=pt1-pt2;
            [theta2,~] = cart2pol(ext2(1),ext2(2));
            land_dist = 0.25; % landing distance
            [x2,y2]=pol2cart(theta2,land_dist);
            land=pt2-[x2 y2];
            
end


function lines2wrl1(Wtiles,land_coord,start_coord)
            color = [1 0 0];
            w=vrworld('arena_tmpl.wrl');
            open(w);
            reload(w);
            points = [];
            for ii=1:length(Wtiles)
                points=[points;Wtiles(ii).x' -0.02.*ones(4,1) -Wtiles(ii).y'];
            end
            idx=[];
            for jj=1:length(Wtiles)
                idx=[idx, (4*(jj-1):4*(jj-1)+3) -1];
            end

            delete(w.Lines.children);

            lines = vrnode(w,'Lines');
            setfield(lines,'rotation',[0 1 0 -1.5708]);
            LS = vrnode(lines,'children','Lines_Shape','Shape');

            LA = vrnode(LS,'appearance','','Appearance');
            LM = vrnode(LA,'material','','Material');
            setfield(LM,'diffuseColor',color);

            LG = vrnode(LS,'geometry','','IndexedFaceSet');
            setfield(LG,'convex','FALSE');
            setfield(LG,'solid','FALSE');
            setfield(LG,'coordIndex',idx');
            coordLG = vrnode(LG,'coord','','Coordinate');
            setfield(coordLG,'point',points);

            material = vrnode(w,'LS_Mat');
            setfield(material,'diffuseColor',color);

            if ~isempty(land_coord)
                w.LandingSpot.translation = [land_coord(2) -0.02 land_coord(1)];
                setfield(material,'transparency',0);
            else
                setfield(material,'transparency',1);
            end
            Quad = vrnode(w,'QuadBody');
            Quad.translation = [start_coord(2) 0.001765 start_coord(1)];

            iso = vrnode(w,'IsoNoRotation');
            iso.position = [start_coord(2) 0.001765 start_coord(1)] + [0.9009 0.6690 0.9900];

            onquad = vrnode(w,'OnQuadNoRotation');
            onquad.position = [start_coord(2) 0.001765 start_coord(1)] + [-3.0000 1.0000 0];

            initNew = evalin('base','init');
            pos_iniziale_prima=initNew.posNED; % da togliere
            if size(points,1)>=2
                %evalin('base','init.posNED=[points(1,2) points(1,1) -0.0460]')
                initNew.posNED = [start_coord(1,2) start_coord(1,1) -0.0460];
                evalin('base','init.posNED=[points(2) points(1) -0.0460]')
                %initNew.posNED = [x(2) x(1) -0.0460];
                
            else
                evalin('caller','init.posNED=[2 2 -0.0460]')
                initNew.posNED = [2 2 -0.0460];
            end
            %evalin('base','init.posNED=initNew.posNED')
            %assignin('base', 'init', initNew);

            pos_iniziale=initNew.posNED; % da togliere
            save(w,fullfile(fileparts(mfilename('fullpath')),'support','arena.wrl'));
            %vrdrawnow;
            close(w);
            % to refresh world in viewers
            w = vrworld(fullfile(fileparts(mfilename('fullpath')),'support','arena.wrl'));
            open(w);
            reload(w);

end

function y = CustomInputSignal_FixedTime(x,timeStamps)

%nr of samples
ns = length(timeStamps);
y = zeros(ns,1);
n_rows=length(x);
%array_length=ns/n_rows;
arr=linspace(1,ns,n_rows+1);
for index=1:n_rows
    y(round(arr(index),0):round(arr(index+1),0))=x(index);
end
%ym=reshape(y,n_rows);
%for index=1:n_rows
%    ym(index,:)=x(index);
%end
%y=reshape(ym,1);
%for index=1:n_rows
%    y(1+((index-1)*array_length):array_length+((index-1)*array_length))=x(index);
%end

end