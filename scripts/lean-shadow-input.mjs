// Bounded offline input. Open once, reject nonregular files, cap allocation and read.
import {openSync,closeSync,fstatSync,readSync,constants} from "node:fs";
export function readBoundedBytes(path,max){
 if(!Number.isSafeInteger(max)||max<1||max>16*1024*1024)throw Error("invalid bound");
 const fd=openSync(path,constants.O_RDONLY|constants.O_NONBLOCK|constants.O_NOFOLLOW);
 try{
  const st=fstatSync(fd);
  if(!st.isFile()||st.size>max)throw Error("invalid file size");
  const b=Buffer.alloc(st.size+1);
  let n=0;
  while(n<b.length){const got=readSync(fd,b,n,b.length-n,null);if(!got)break;n+=got;}
  if(n!==st.size)throw Error("file changed during read");
  return b.subarray(0,n);
 }finally{closeSync(fd);}
}

export function readBounded(path,max){return readBoundedBytes(path,max).toString("utf8");}
