%function [confInts_upper, confInts_lower] = get_conf_ints(dataTable,myParams,myModelHandle,varargin)
function ci = get_conf_ints(dataTable,myParams,myModelHandle)


jacobian = numeric_jacobian(dataTable,myParams,myModelHandle);
hessian = transpose(jacobian)*jacobian;
variances = diag(pinv(hessian));
dof = size(jacobian,1)-size(jacobian,2); % dof = N-P
ci = sqrt(variances)*tinv(0.975,dof);


end